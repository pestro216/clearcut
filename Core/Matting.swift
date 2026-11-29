import Foundation
import Accelerate

/// How sure Clearcut is about a cutout.
public enum Confidence: Equatable {
    case good
    case check(String)
    case failed(String)

    public var needsAttention: Bool {
        if case .good = self { return false }
        return true
    }
}

public struct Matte {
    public var width: Int
    public var height: Int
    /// Full-resolution alpha, 0 background ... 255 item.
    public var alpha: [UInt8]
    public var confidence: Confidence
    /// Diagnostics for the quality report.
    public var notes: [String: Double]
    /// The surface learned from this photo, when it was clear enough to reuse for the batch.
    public var learnedSurface: SurfaceModel? = nil
}

public struct MatteOptions {
    /// Use the photo's own colours to recover parts the model missed and remove background it kept.
    public var colourEvidence = true
    /// Edge-aware refinement against the full-resolution photo.
    public var guidedRefinement = true
    /// Guided filter radius in working-resolution pixels.
    public var guidedRadius = 5
    /// Guided filter regulariser (smaller follows image edges more closely).
    public var guidedEps: Float = 0.0025
    /// Values below/above these become fully clear/opaque. A light clean-up, not a steepening.
    public var levelsLow: Float = 0.03
    public var levelsHigh: Float = 0.97
    /// Solve edge alpha in linear light (true) or in encoded sRGB (false).
    public var linearEdges = true
    /// Use a model of the surface (learned here or from earlier photos) to keep everything that
    /// isn't surface and drop surface the model kept.
    /// Off by default: the cutout network does this job generally; kept for comparison in the bench.
    public var surfaceEvidence = false
    /// The surface learned from earlier photos in the batch, if any.
    public var surface: SurfaceModel?

    public init() {}
}

/// Turns the model's coarse probability into an accurate full-resolution alpha matte.
///
/// 1. Remove stray islands the model picked up.
/// 2. Where the item stands clearly apart from a fairly even background, use colour evidence
///    to add back parts the model missed (thin straps, protrusions) and take out background
///    it kept (gaps, holes). Shadows on the background are recognised and left out.
///    When the item and background are too alike (light on light, dark on dark) this step
///    switches itself off rather than guess.
/// 3. Snap the outline to the real edges of the full-resolution photo with a colour guided
///    filter (He et al.), computed at working resolution and applied at full resolution.
///    Soft, genuine transitions survive; nothing is artificially steepened or choked.
public enum Matting {
    /// Optional hook for the quality bench to inspect intermediate maps (never set in the app).
    nonisolated(unsafe) public static var debugHook: ((String, Plane) -> Void)?

    public static func refine(full: RGBAImage, segmentation seg: Segmentation, options: MatteOptions = MatteOptions()) -> Matte {
        let ww = seg.prob.width, wh = seg.prob.height, n = ww * wh
        let longW = Float(max(ww, wh))
        var notes: [String: Double] = [:]
        var flags: [String] = []
        notes["instances"] = Double(seg.instanceCount)
        notes["zoomed"] = seg.zoomed ? 1 : 0

        let guide = full.resized(width: ww, height: wh)
        let R = guide.channel(0), G = guide.channel(1), B = guide.channel(2)
        var p = seg.prob

        // 1. Islands: keep components at least 4% the size of the largest.
        var fg = p.data.map { $0 > 0.5 }
        let (labels, sizes) = Regions.label(fg, width: ww, height: wh)
        let biggest = sizes.dropFirst().max() ?? 0
        if biggest == 0 && !(options.surfaceEvidence && options.surface != nil) {
            return Matte(width: full.width, height: full.height, alpha: [UInt8](repeating: 0, count: full.width * full.height),
                         confidence: .failed("No item found"), notes: notes)
        }
        var removedIslands = 0
        for i in 0..<n where fg[i] {
            if Float(sizes[Int(labels[i])]) < Float(biggest) * 0.04 { fg[i] = false; removedIslands += 1 }
        }
        if removedIslands > 0 {
            let keep = Plane(width: ww, height: wh, data: fg.map { $0 ? 1 : 0 }).boxBlurred(radius: 3)
            for i in 0..<n where keep.data[i] == 0 { p.data[i] = 0 }
        }
        notes["islandsRemovedPx"] = Double(removedIslands)
        let components = sizes.dropFirst().filter { Float($0) >= Float(biggest) * 0.04 }.count
        notes["components"] = Double(components)

        // 1b. Surface evidence.
        var surfaceOutcome = SurfaceOutcome.unused
        var learned: SurfaceModel?
        var surfaceMaps: SurfaceMaps?
        if options.surfaceEvidence {
            let r = surfaceEvidence(R: R, G: G, B: B, prob: &p, fg: &fg, prior: options.surface, longSide: longW, notes: &notes)
            surfaceOutcome = r.outcome
            learned = r.learned
            surfaceMaps = r.maps
            if let w = r.warning { flags.append(w) }
        }
        if surfaceOutcome == .fillsFrame || fg.allSatisfy({ !$0 }) {
            let why = surfaceOutcome == .fillsFrame ? "Nothing to remove, the item fills the photo" : "No item found"
            return Matte(width: full.width, height: full.height, alpha: [UInt8](repeating: 0, count: full.width * full.height),
                         confidence: .failed(why), notes: notes, learnedSurface: learned)
        }
        var fgArea = fg.reduce(0) { $0 + ($1 ? 1 : 0) }

        // 2. Colour evidence.
        var zPlane: (z: Plane, match: Plane)?
        if options.colourEvidence {
            let ev = colourEvidence(R: R, G: G, B: B, prob: &p, fg: &fg, longSide: longW, notes: &notes, zOut: &zPlane)
            if let warning = ev { flags.append(warning) }
            fgArea = fg.reduce(0) { $0 + ($1 ? 1 : 0) }
        }

        // 2b. See-through patches enclosed by the item are kept only if what shows through them
        // looks like the surface; otherwise they are the item's own material (a dark fold on a
        // dark coat on a grey floor) and are filled. Covers every earlier step and the network.
        let filledHoles = fillFalseHoles(R: R, G: G, B: B, prob: &p, fg: &fg)
        notes["falseHolesFilledPx"] = Double(filledHoles)
        if filledHoles > 0 { fgArea = fg.reduce(0) { $0 + ($1 ? 1 : 0) } }

        let areaFrac = Float(fgArea) / Float(n)
        notes["areaFraction"] = Double(areaFrac)

        // 3. Guided refinement, applied at full resolution.
        let alpha: [UInt8]
        if options.guidedRefinement {
            alpha = guidedUpsample(full: full, R: R, G: G, B: B, p: p, radius: options.guidedRadius, eps: options.guidedEps,
                                   low: options.levelsLow, high: options.levelsHigh, linear: options.linearEdges,
                                   surface: surfaceMaps?.model, item: surfaceMaps?.itemModel)
        } else {
            let up = p.resized(width: full.width, height: full.height)
            alpha = levels(up, low: options.levelsLow, high: options.levelsHigh)
        }

        // Background left between parts of the item: patches in the final cutout that look exactly
        // like the background and are surrounded by product that does not (comb teeth, a handle).
        if let maps = zPlane {
            let z = maps.z, match = maps.match
            let aw = Plane(bytes: alpha, width: full.width, height: full.height).resized(width: ww, height: wh)
            var inside = [Bool](repeating: false, count: n)
            let solid = aw.map { $0 > 0.5 ? 1 : 0 }.boxBlurred(radius: 2)
            for i in 0..<n where solid.data[i] >= 0.999 && match.data[i] < 4 { inside[i] = true }
            let (lab, sz) = Regions.label(inside, width: ww, height: wh)
            var ring = [[Float]](repeating: [], count: sz.count)
            for i in 0..<n {
                let l = Int(lab[i]); if l == 0 || sz[l] < 6 { continue }
                let x = i % ww, y = i / ww
                for (nx, ny) in [(x - 3, y), (x + 3, y), (x, y - 3), (x, y + 3)] where nx >= 0 && ny >= 0 && nx < ww && ny < wh {
                    let j = ny * ww + nx
                    if aw.data[j] > 0.5 && !inside[j] && ring[l].count < 300 { ring[l].append(z.data[j]) }
                }
            }
            var left = 0
            for l in 1..<sz.count where sz[l] >= 6 && ring[l].count >= 6 && median(ring[l]) >= 8 { left += sz[l] }
            let solidArea = max(1, aw.data.reduce(0) { $0 + ($1 > 0.5 ? 1 : 0) })
            let share = Float(left) / Float(solidArea)
            notes["backgroundLeftInside"] = Double(share)
            if share > 0.01 && flags.isEmpty { flags.append("Some background may be left between parts of the item") }
        }

        // Confidence.
        var confidence: Confidence = .good
        if surfaceOutcome == .fillsFrame || areaFrac > 0.995 {
            confidence = .failed("Nothing to remove, the item fills the photo")
        } else if areaFrac < 0.002 {
            confidence = .failed("The item is too small to cut out reliably")
        } else if areaFrac > 0.92 {
            confidence = .check("The item fills almost the whole frame")
        } else if seg.unsure {
            confidence = .check("Hard to tell the item from the surface, check the right part was kept")
        } else if let f = flags.first {
            confidence = .check(f)
        } else if surfaceOutcome == .surfaceOnly {
            confidence = .check("Cut out from the surface colour, worth checking the edges")
        }
        return Matte(width: full.width, height: full.height, alpha: alpha, confidence: confidence, notes: notes,
                     learnedSurface: confidence == .good ? learned : nil)
    }

    // MARK: Surface evidence

    enum SurfaceOutcome { case unused, used, surfaceOnly, fillsFrame }

    /// Keeps everything that clearly isn't the surface and drops surface the model kept.
    /// - Restores parts the model left out that are unlike the surface and touch the item
    ///   (a vest's lining, a zip pull), and, when the model found little or nothing (close-ups),
    ///   builds the cutout from the surface alone.
    /// - Removes surface the model kept (carpet in gaps and along the hem), unless the item itself
    ///   looks like the surface, in which case it leaves the model's outline alone.
    private static func surfaceEvidence(R: Plane, G: Plane, B: Plane, prob p: inout Plane, fg: inout [Bool], prior: SurfaceModel?,
                                        longSide: Float, notes: inout [String: Double])
        -> (outcome: SurfaceOutcome, learned: SurfaceModel?, maps: SurfaceMaps?, warning: String?) {
        let w = p.width, h = p.height, n = w * h
        let Rb = R.gaussianBlurred(sigma: 1.0), Gb = G.gaussianBlurred(sigma: 1.0), Bb = B.gaussianBlurred(sigma: 1.0)
        let visionArea = fg.reduce(0) { $0 + ($1 ? 1 : 0) }
        let visionFrac = Float(visionArea) / Float(n)
        notes["visionArea"] = Double(visionFrac)

        // The surface as Apple's model sees it: confident background well away from the item.
        var own: SurfaceModel?
        var bgFrac: Float = 0
        if visionArea > 0 {
            let near = Plane(width: w, height: h, data: fg.map { $0 ? 1 : 0 }).boxBlurred(radius: max(2, Int(0.015 * longSide)))
            var bg = [Bool](repeating: false, count: n)
            var c = 0
            for i in 0..<n where p.data[i] < 0.03 && near.data[i] == 0 { bg[i] = true; c += 1 }
            bgFrac = Float(c) / Float(n)
            if bgFrac > 0.05 {
                let s = SurfaceAnalysis.samples(Rb, Gb, Bb, where: bg)
                own = SurfaceModel.fit(r: s.0, g: s.1, b: s.2)
            }
        }
        notes["surfaceSampleFraction"] = Double(bgFrac)

        // Prefer the batch's surface (fitted to this photo's exposure) when it is visible here.
        // This photo's own view of the surface is used only when the model clearly found a whole
        // item on it; when it found a sliver (just the tape measure), "background" is mostly item.
        let ownTrusted = own != nil && bgFrac >= 0.15 && visionFrac >= 0.12
        var model: SurfaceModel?
        if let prior {
            let (adapted, cov) = SurfaceAnalysis.adapt(prior, R: Rb, G: Gb, B: Bb)
            notes["priorCoverage"] = Double(cov)
            if cov >= 0.05 { model = adapted }
        }
        if let o = own, ownTrusted {
            // With a batch surface as well, use this photo's own only if they describe the same thing.
            if let m = model {
                let ownCov = SurfaceAnalysis.coverage(R: Rb, G: Gb, B: Bb, model: o)
                let priorCov = SurfaceAnalysis.coverage(R: Rb, G: Gb, B: Bb, model: m)
                if priorCov > 0.5 * ownCov { model = o }
            } else {
                model = o
            }
        }
        guard let surface = model else { notes["surfaceEvidence"] = 0; return (.unused, nil, nil, nil) }
        notes["surfaceEvidence"] = 1
        let learned = ownTrusted ? own : nil

        // The item's own colours, from the middle of what the model is sure about.
        var itemModel: SurfaceModel?
        if visionArea > 400 {
            let core = Plane(width: w, height: h, data: p.data.map { $0 > 0.97 ? 1 : 0 }).boxBlurred(radius: 3)
            let s = SurfaceAnalysis.samples(Rb, Gb, Bb, where: core.data.map { $0 >= 0.999 })
            itemModel = SurfaceModel.fit(r: s.0, g: s.1, b: s.2, clusters: 6)
        }
        let maps = SurfaceAnalysis.maps(R: R, G: G, B: B, model: surface, itemModel: itemModel, longSide: longSide)
        let coarse = maps.coarseSurface.data
        // Decisively surface: surface close up and over the wider area, and unlike the item.
        var surf = [Bool](repeating: false, count: n)
        for i in 0..<n where maps.surfaceShare.data[i] > 0.6 && coarse[i] > 0.5 && maps.otherShare.data[i] < 0.15
            && (maps.unlikeItem?[i] ?? true) {
            surf[i] = true
        }
        let wideSurface = coarse.reduce(0) { $0 + ($1 > 0.6 ? 1 : 0) }
        notes["surfaceShare"] = Double(Float(wideSurface) / Float(n))

        // No surface to speak of: the photo is all item (a lining or label close-up).
        if Float(wideSurface) < 0.01 * Float(n) && (visionFrac < 0.05 || visionFrac > 0.85) {
            for i in 0..<n { fg[i] = true; p.data[i] = 1 }
            return (.fillsFrame, learned, maps, nil)
        }

        // Regions decided at the wide scale get their outline from the close-up decisions in a band
        // around it, then the guided filter places the edge exactly.
        func sharpen(_ item: inout [Bool]) {
            let band = Plane(width: w, height: h, data: item.map { $0 ? 1 : 0 }).boxBlurred(radius: maps.coarseRadius)
            for i in 0..<n where band.data[i] > 0.02 && band.data[i] < 0.98 {
                item[i] = maps.surfaceShare.data[i] < 0.5
            }
        }

        if visionFrac < 0.02 {
            // Apple's model found (almost) nothing. Build the cutout from the surface: everything
            // that isn't surface over the wider area, in pieces large enough to be the item.
            var item = coarse.map { $0 < 0.5 }
            sharpen(&item)
            let (lab, sz) = Regions.label(item, width: w, height: h)
            let minPiece = Int(0.01 * Float(n))
            for i in 0..<n where item[i] && sz[Int(lab[i])] < minPiece { item[i] = false }
            fillHoles(&item, surface: surf, width: w, height: h)
            let area = Float(item.reduce(0) { $0 + ($1 ? 1 : 0) }) / Float(n)
            notes["surfaceOnlyArea"] = Double(area)
            guard area > 0.02 else { return (.unused, learned, maps, nil) }
            for i in 0..<n { fg[i] = item[i]; p.data[i] = item[i] ? 1 : 0 }
            p = p.gaussianBlurred(sigma: 0.8)
            return (.surfaceOnly, learned, maps, nil)
        }

        // Restore: regions that aren't surface over the wider area and touch the item (a lining,
        // the rest of a garment beside the tape measure the model picked out).
        var cand = [Bool](repeating: false, count: n)
        for i in 0..<n where coarse[i] < 0.35 && !fg[i] { cand[i] = true }
        sharpen(&cand)
        for i in 0..<n where fg[i] { cand[i] = false }
        let grown = Plane(width: w, height: h, data: fg.map { $0 ? 1 : 0 }).boxBlurred(radius: 2)
        let (cl, cs) = Regions.label(cand, width: w, height: h)
        var touches = [Bool](repeating: false, count: cs.count)
        for i in 0..<n { let l = Int(cl[i]); if l > 0 && grown.data[i] > 0 { touches[l] = true } }
        let minRestore = max(16, Int(0.0002 * Float(n)))
        // A restored region is part of the item, so it can't dwarf it, unless the model found only a sliver.
        let maxRestore = visionFrac < 0.2 ? n : Int(1.5 * Float(visionArea))
        var restored = 0
        for i in 0..<n {
            let l = Int(cl[i])
            if l > 0 && touches[l] && cs[l] >= minRestore && cs[l] <= maxRestore { fg[i] = true; p.data[i] = 1; restored += 1 }
        }
        notes["surfaceRestoredPx"] = Double(restored)

        // Remove surface the model kept.
        var carve = 0
        for i in 0..<n where fg[i] && surf[i] { carve += 1 }
        let fgNow = fg.reduce(0) { $0 + ($1 ? 1 : 0) }
        var warning: String?
        if Float(carve) > 0.3 * Float(fgNow) {
            notes["surfaceCarveRejected"] = 1
            warning = "Parts of the item look like the surface, worth checking"
            carve = 0
        } else if carve > 0 {
            for i in 0..<n where fg[i] && surf[i] { fg[i] = false; p.data[i] = 0 }
        }
        notes["surfaceCarvedPx"] = Double(carve)
        if restored > 0 || carve > 0 {
            var item = fg
            fillHoles(&item, surface: surf, width: w, height: h)
            for i in 0..<n where item[i] && !fg[i] { fg[i] = true; p.data[i] = 1 }
            p = p.gaussianBlurred(sigma: 0.8)
        }
        return (.used, learned, maps, warning)
    }

    /// Fills enclosed gaps in the item that aren't surface (a shaded crease, a dark seam).
    private static func fillHoles(_ item: inout [Bool], surface: [Bool], width w: Int, height h: Int) {
        let n = w * h
        let gaps = item.map { !$0 }
        let (lab, sz) = Regions.label(gaps, width: w, height: h)
        var border = [Bool](repeating: false, count: sz.count)
        for x in 0..<w { border[Int(lab[x])] = true; border[Int(lab[(h - 1) * w + x])] = true }
        for y in 0..<h { border[Int(lab[y * w])] = true; border[Int(lab[y * w + w - 1])] = true }
        var surfCount = [Int](repeating: 0, count: sz.count)
        for i in 0..<n where surface[i] { surfCount[Int(lab[i])] += 1 }
        for i in 0..<n {
            let l = Int(lab[i])
            if l > 0 && !border[l] && Float(surfCount[l]) < 0.3 * Float(sz[l]) { item[i] = true }
        }
    }

    // MARK: Colour evidence

    /// Returns a warning when the photo's colours disagree strongly with the model.
    private static func colourEvidence(R: Plane, G: Plane, B: Plane, prob p: inout Plane, fg: inout [Bool],
                                       longSide: Float, notes: inout [String: Double], zOut: inout (z: Plane, match: Plane)?) -> String? {
        let w = p.width, h = p.height, n = w * h
        let fgPlane = Plane(width: w, height: h, data: fg.map { $0 ? 1 : 0 })

        // Confident background: low probability and well away from the item.
        let nearR = max(2, Int(0.02 * longSide))
        let near = fgPlane.boxBlurred(radius: nearR)
        var bgW = [Float](repeating: 0, count: n)
        var bgCount = 0
        for i in 0..<n where p.data[i] < 0.03 && near.data[i] == 0 { bgW[i] = 1; bgCount += 1 }
        let bgFrac = Float(bgCount) / Float(n)
        notes["backgroundSampleFraction"] = Double(bgFrac)
        guard bgFrac > 0.08 else { notes["colourEvidence"] = 0; return nil }

        // Smooth background estimate everywhere (normalised convolution), follows lighting falloff.
        let sigma = 0.05 * longSide
        let wPlane = Plane(width: w, height: h, data: bgW)
        let den = wPlane.gaussianBlurred(sigma: sigma)
        let denWide = wPlane.gaussianBlurred(sigma: sigma * 4)
        // Where no background is nearby (under the middle of a large item), fall back to a wider
        // neighbourhood, then to the photo's overall background colour. Never to black.
        func bgEstimate(_ c: Plane) -> Plane {
            let cw = c * wPlane
            let near = cw.gaussianBlurred(sigma: sigma), wide = cw.gaussianBlurred(sigma: sigma * 4)
            var total: Float = 0
            for i in 0..<n where bgW[i] == 1 { total += c.data[i] }
            let global = total / Float(max(1, bgCount))
            let dnA = den.data, dwA = denWide.data, nA = near.data, wA = wide.data
            let out = [Float](unsafeUninitializedCapacity: n) { oBuf, done in
                let o = oBuf
                Parallel.forBands(n, grain: 32_768) { range in
                    for i in range {
                        let dn = dnA[i], dw = dwA[i]
                        if dn > 0.02 { o[i] = nA[i] / dn }
                        else if dw > 0.005 { o[i] = wA[i] / dw }
                        else { o[i] = global }
                    }
                }
                done = n
            }
            return Plane(width: w, height: h, data: out)
        }
        let bR = bgEstimate(R), bG = bgEstimate(G), bB = bgEstimate(B)

        // Distance from the background, tolerant of shadows (darker, same hue).
        // `E` is the plain colour distance, with no allowance for shadow, and `deep` marks pixels
        // that pass as shadow only by being under 55% of the surface's brightness. Indoor shadow on
        // a floor is rarely that deep, but the lighter folds of a black or grey garment on grey
        // concrete are, and were cut out as see-through blotches (28 Nov 2026, Columbia
        // close-ups). So a deep "shadow" must also match the surface's plain colour to count as a
        // gap; a mild one (narrow gaps in an item's own shadow, like comb teeth) still counts.
        var D = [Float](repeating: 0, count: n)
        var E = [Float](repeating: 0, count: n)
        var shadowLike = [Bool](repeating: false, count: n)
        var deep = [Bool](repeating: false, count: n)
        D.withUnsafeMutableBufferPointer { dBuf in shadowLike.withUnsafeMutableBufferPointer { sBuf in E.withUnsafeMutableBufferPointer { eBuf in deep.withUnsafeMutableBufferPointer { kBuf in
            let dp = dBuf, sp = sBuf, ep = eBuf, kp = kBuf
            Parallel.forBands(n, grain: 16_384) { range in
                for i in range {
                    let r = R.data[i], g = G.data[i], b = B.data[i]
                    let rb = bR.data[i], gb = bG.data[i], bb = bB.data[i]
                    let dr = r - rb, dg = g - gb, db = b - bb
                    let euclid = sqrt(dr * dr + dg * dg + db * db)
                    ep[i] = euclid
                    let L = (r + g + b) / 3 + 0.004, Lb = (rb + gb + bb) / 3 + 0.004
                    let ratio = L / Lb
                    let cr = r / L - rb / Lb, cg = g / L - gb / Lb, cb = b / L - bb / Lb
                    let chroma = sqrt(cr * cr + cg * cg + cb * cb) * 0.33 * min(1, min(L, Lb) / 0.15)
                    if ratio > 0.35 && ratio < 1.04 && chroma < 0.06 {
                        sp[i] = true
                        kp[i] = ratio < 0.55
                        dp[i] = chroma
                    } else {
                        dp[i] = euclid
                    }
                }
            }
        } } } }

        // Background noise level (robust).
        var bgD: [Float] = [], bgE: [Float] = []
        bgD.reserveCapacity(bgCount / 7 + 1); bgE.reserveCapacity(bgCount / 7 + 1)
        var k = 0
        for i in 0..<n where bgW[i] == 1 { if k % 7 == 0 { bgD.append(D[i]); bgE.append(E[i]) }; k += 1 }
        let noise = max(0.012, median(bgD) * 1.4826)
        let noiseE = max(0.012, median(bgE) * 1.4826)
        notes["backgroundNoise"] = Double(noise)

        // How clearly the item stands apart from the background.
        let core = fgPlane.boxBlurred(radius: 3)
        var coreZ: [Float] = []
        for i in stride(from: 0, to: n, by: 3) where core.data[i] >= 0.999 { coreZ.append(D[i] / noise) }
        let separation = coreZ.isEmpty ? 0 : median(coreZ)
        notes["separation"] = Double(separation)
        // Distance from the background in noise units, lightly smoothed. Made once: the carving
        // below and the "background left inside" check after the guided filter both use it.
        let zMap: Plane? = separation >= 8 ? Plane(width: w, height: h, data: D).map { $0 / noise }.boxBlurred(radius: 1) : nil
        // Where the only likeness is a deep shadow, the plain colour must match too. Never more
        // than the shadow-tolerant map alone.
        let matchMap: Plane? = zMap.map { zm in
            let e = Plane(width: w, height: h, data: E).map { $0 / noiseE }.boxBlurred(radius: 1)
            let k = Plane(width: w, height: h, data: deep.map { $0 ? 1 : 0 }).boxBlurred(radius: 1)
            var out = zm.data
            for i in 0..<n where k.data[i] >= 0.5 { out[i] = max(out[i], e.data[i]) }
            return Plane(width: w, height: h, data: out)
        }
        if let zMap, let matchMap { zOut = (zMap, matchMap) }
        guard separation >= 6 else {
            notes["colourEvidence"] = 0
            return "Item and background are similar in colour, so edges may be soft"
        }
        notes["colourEvidence"] = 1

        var fgArea = fg.reduce(0) { $0 + ($1 ? 1 : 0) }
        var warning: String?

        // Recover parts the model missed: regions that are clearly not background, touch the
        // item, and are made of the same material as the part of the item they touch
        // (a strap continuing from a watch). Background texture, other objects and shadows fail
        // the material test and are left out.
        let reach = fgPlane.boxBlurred(radius: max(4, Int(0.10 * longSide)))
        var cand = [Bool](repeating: false, count: n)
        for i in 0..<n where !fg[i] && !shadowLike[i] && reach.data[i] > 0 && D[i] / noise > 12 { cand[i] = true }
        let (cl, cs) = Regions.label(cand, width: w, height: h)
        // Mean colour per candidate region, and the mean colour of the item pixels it touches.
        let nc = cs.count
        var sumC = [Float](repeating: 0, count: nc * 3), sumT = [Float](repeating: 0, count: nc * 3), cntT = [Int](repeating: 0, count: nc)
        for i in 0..<n {
            let l = Int(cl[i]); if l == 0 { continue }
            sumC[l * 3] += R.data[i]; sumC[l * 3 + 1] += G.data[i]; sumC[l * 3 + 2] += B.data[i]
            let x = i % w, y = i / w
            for (nx, ny) in [(x - 2, y), (x + 2, y), (x, y - 2), (x, y + 2)] where nx >= 0 && ny >= 0 && nx < w && ny < h {
                let j = ny * w + nx
                if fg[j] {
                    sumT[l * 3] += R.data[j]; sumT[l * 3 + 1] += G.data[j]; sumT[l * 3 + 2] += B.data[j]; cntT[l] += 1
                }
            }
        }
        var accept = [Bool](repeating: false, count: nc)
        var recoveredCount = 0
        let maxRegion = max(20, Int(0.15 * Float(fgArea)))
        for l in 1..<nc where cntT[l] >= 3 && cs[l] <= maxRegion {
            let cr = sumC[l * 3] / Float(cs[l]), cg = sumC[l * 3 + 1] / Float(cs[l]), cb = sumC[l * 3 + 2] / Float(cs[l])
            let tr = sumT[l * 3] / Float(cntT[l]), tg = sumT[l * 3 + 1] / Float(cntT[l]), tb = sumT[l * 3 + 2] / Float(cntT[l])
            let d = sqrt((cr - tr) * (cr - tr) + (cg - tg) * (cg - tg) + (cb - tb) * (cb - tb))
            if d < 0.10 { accept[l] = true; recoveredCount += cs[l] }
        }
        notes["recoveredPx"] = Double(recoveredCount)
        if recoveredCount > 0 {
            for i in 0..<n where accept[Int(cl[i])] { fg[i] = true; p.data[i] = 1 }
            fgArea += recoveredCount
        }

        // Carve gaps the model filled in (between comb teeth, inside a handle): regions inside
        // the item whose colour matches the background around them, and which are surrounded by
        // product that is itself clearly different from the background. A light product on a
        // light surface fails that second test, so it is never carved into.
        var carved = 0
        if let z = zMap, let match = matchMap {
            var hole = [Bool](repeating: false, count: n)
            for i in 0..<n where fg[i] && match.data[i] < 2.5 { hole[i] = true }
            let (hl, hs) = Regions.label(hole, width: w, height: h)
            debugHook?("z", z.map { min(1, $0 / 10) })
            debugHook?("prob_before_carve", p)
            debugHook?("holes", Plane(width: w, height: h, data: hole.map { $0 ? 1 : 0 }))
            let minHole = max(12, Int(0.0001 * Float(n)))
            var ring = [[Float]](repeating: [], count: hs.count)
            for i in 0..<n {
                let l = Int(hl[i]); if l == 0 || hs[l] < minHole { continue }
                let x = i % w, y = i / w
                for (nx, ny) in [(x - 2, y), (x + 2, y), (x, y - 2), (x, y + 2)] where nx >= 0 && ny >= 0 && nx < w && ny < h {
                    let j = ny * w + nx
                    if fg[j] && !hole[j] && ring[l].count < 400 { ring[l].append(z.data[j]) }
                }
            }
            var carve = [Bool](repeating: false, count: hs.count)
            for c in 1..<hs.count where hs[c] >= minHole && hs[c] < fgArea / 2 && ring[c].count >= 8 {
                if median(ring[c]) >= 8 { carve[c] = true; carved += hs[c] }
            }
            if debugHook != nil {
                for c in 1..<hs.count where hs[c] >= minHole {
                    print("HOLE size=\(hs[c]) ring=\(ring[c].count) median=\(ring[c].isEmpty ? -1 : median(ring[c])) carve=\(carve[c]) fgArea=\(fgArea)")
                }
            }
            if Float(carved) > 0.6 * Float(fgArea) {
                warning = "Parts of the item look like the background"
                notes["carveRejected"] = 1
                carved = 0
            } else if carved > 0 {
                for i in 0..<n where hole[i] && carve[Int(hl[i])] { fg[i] = false; p.data[i] = 0 }
            }
        }
        notes["carvedPx"] = Double(carved)

        if recoveredCount > 0 || carved > 0 {
            // The edits are hard-edged at working resolution; soften by a pixel so the
            // guided filter can place the edge precisely.
            p = p.gaussianBlurred(sigma: 0.8)
        }
        return warning
    }

    // MARK: False holes

    /// Fills see-through patches enclosed by the item that don't look like the surface around it.
    ///
    /// A patch is any region where the cutout is not solid (probability under 0.85) that doesn't
    /// reach the edge of the photo through other non-solid pixels, so it is surrounded by item.
    /// It stays see-through only if most of its pixels look like the surface outside the item:
    /// the same colours (smoothed colour histograms of surface and item), or that surface in
    /// shadow (every channel dimmed alike, not too dark). Real gaps (between comb teeth, inside a
    /// handle, between an arm and the body) show the surface and are kept; a dark fold of a dark
    /// item looks like the item, not the floor, and is filled. When in doubt it fills: a gap left
    /// solid is easy to fix with touch-up, while blotches in the item spoil the photo.
    /// Returns how many pixels were filled.
    static func fillFalseHoles(R: Plane, G: Plane, B: Plane, prob p: inout Plane, fg: inout [Bool]) -> Int {
        let w = p.width, h = p.height, n = w * h
        guard n > 0, R.count == n, G.count == n, B.count == n else { return 0 }
        let open = p.data.map { $0 < 0.85 }
        let (lab, sz) = Regions.label(open, width: w, height: h)
        let nc = sz.count
        guard nc > 1 else { return 0 }
        var outer = [Bool](repeating: false, count: nc)
        for x in 0..<w { outer[Int(lab[x])] = true; outer[Int(lab[(h - 1) * w + x])] = true }
        for y in 0..<h { outer[Int(lab[y * w])] = true; outer[Int(lab[y * w + w - 1])] = true }
        guard (1..<nc).contains(where: { !outer[$0] }) else { return 0 }

        @inline(__always) func bin(_ i: Int) -> Int {
            let r = min(15, max(0, Int(R.data[i] * 16))), g = min(15, max(0, Int(G.data[i] * 16))), b = min(15, max(0, Int(B.data[i] * 16)))
            return r << 8 | g << 4 | b
        }
        var bgHist = [Int](repeating: 0, count: 4096), fgHist = [Int](repeating: 0, count: 4096)
        var bgN = 0, fgN = 0
        var mean: (Float, Float, Float) = (0, 0, 0)
        for i in 0..<n {
            let l = Int(lab[i])
            if l != 0 && outer[l] && p.data[i] < 0.03 {
                bgHist[bin(i)] += 1; bgN += 1
                mean.0 += R.data[i]; mean.1 += G.data[i]; mean.2 += B.data[i]
            } else if p.data[i] > 0.97 {
                fgHist[bin(i)] += 1; fgN += 1
            }
        }
        // Without a clear view of both the surface and the item, there is nothing to judge by.
        guard bgN > 200, fgN > 200 else { return 0 }
        mean = (max(0.004, mean.0 / Float(bgN)), max(0.004, mean.1 / Float(bgN)), max(0.004, mean.2 / Float(bgN)))
        func density(_ hist: [Int], _ total: Int, _ b: Int) -> Float {
            let r = b >> 8, g = (b >> 4) & 15, bl = b & 15
            var sum = 0
            for dr in -1...1 { let rr = r + dr; if rr < 0 || rr > 15 { continue }
                for dg in -1...1 { let gg = g + dg; if gg < 0 || gg > 15 { continue }
                    for db in -1...1 { let bb = bl + db; if bb < 0 || bb > 15 { continue }
                        sum += hist[rr << 8 | gg << 4 | bb]
                    }
                }
            }
            return Float(sum) / Float(total * 27)
        }
        // Whether a colour bin looks like the surface depends only on the bin: judged once per
        // bin rather than once per pixel.
        let binIsSurface: [Bool] = (0..<4096).map { b in
            let dB = density(bgHist, bgN, b), dF = density(fgHist, fgN, b)
            return dB > 3 * dF && dB > 2 / 4096
        }
        var total = [Int](repeating: 0, count: nc), surfaceLike = [Int](repeating: 0, count: nc)
        for i in 0..<n {
            let l = Int(lab[i])
            if l == 0 || outer[l] { continue }
            total[l] += 1
            var surface = binIsSurface[bin(i)]
            if !surface {
                let r = R.data[i] / mean.0, g = G.data[i] / mean.1, bl = B.data[i] / mean.2
                let lo = min(r, g, bl), hi = max(r, g, bl)
                if lo > 0.4 && hi < 0.97 && hi - lo < 0.10 { surface = true }
            }
            if surface { surfaceLike[l] += 1 }
        }
        var fill = [Bool](repeating: false, count: nc)
        var filled = 0
        for l in 1..<nc where !outer[l] && total[l] > 0 && Float(surfaceLike[l]) < 0.5 * Float(total[l]) {
            fill[l] = true
            filled += total[l]
        }
        guard filled > 0 else { return 0 }
        for i in 0..<n where fill[Int(lab[i])] { p.data[i] = 1; fg[i] = true }
        return filled
    }

    // MARK: Guided upsampling

    /// Colour guided filter at working resolution; coefficients bilinearly upsampled and
    /// applied to every full-resolution pixel (He & Sun, "Fast Guided Filter").
    static func guidedUpsample(full: RGBAImage, R: Plane, G: Plane, B: Plane, p: Plane,
                               radius r: Int, eps: Float, low: Float, high: Float, linear: Bool = true,
                               surface: SurfaceModel? = nil, item: SurfaceModel? = nil) -> [UInt8] {
        let w = p.width, h = p.height, n = w * h
        func mean(_ x: Plane) -> Plane { x.boxBlurred(radius: r) }
        let mR = mean(R), mG = mean(G), mB = mean(B), mP = mean(p)
        let mRP = mean(R * p), mGP = mean(G * p), mBP = mean(B * p)
        let mRR = mean(R * R), mRG = mean(R * G), mRB = mean(R * B)
        let mGG = mean(G * G), mGB = mean(G * B), mBB = mean(B * B)

        var aR = [Float](repeating: 0, count: n), aG = aR, aB = aR, bb = aR
        aR.withUnsafeMutableBufferPointer { aRp in aG.withUnsafeMutableBufferPointer { aGp in
        aB.withUnsafeMutableBufferPointer { aBp in bb.withUnsafeMutableBufferPointer { bbp in
            let aRo = aRp, aGo = aGp, aBo = aBp, bbo = bbp
            Parallel.forBands(n, grain: 16_384) { range in
                for i in range {
                    let mr = mR.data[i], mg = mG.data[i], mb = mB.data[i], mp = mP.data[i]
                    let cr = mRP.data[i] - mr * mp, cg = mGP.data[i] - mg * mp, cb = mBP.data[i] - mb * mp
                    let s11 = mRR.data[i] - mr * mr + eps, s12 = mRG.data[i] - mr * mg, s13 = mRB.data[i] - mr * mb
                    let s22 = mGG.data[i] - mg * mg + eps, s23 = mGB.data[i] - mg * mb, s33 = mBB.data[i] - mb * mb + eps
                    // Inverse of the symmetric 3x3 covariance via cofactors.
                    let c11 = s22 * s33 - s23 * s23, c12 = s13 * s23 - s12 * s33, c13 = s12 * s23 - s13 * s22
                    let c22 = s11 * s33 - s13 * s13, c23 = s13 * s12 - s11 * s23, c33 = s11 * s22 - s12 * s12
                    let det = s11 * c11 + s12 * c12 + s13 * c13
                    if abs(det) < 1e-12 { bbo[i] = mp; continue }
                    let inv = 1 / det
                    let ar = (c11 * cr + c12 * cg + c13 * cb) * inv
                    let ag = (c12 * cr + c22 * cg + c23 * cb) * inv
                    let ab = (c13 * cr + c23 * cg + c33 * cb) * inv
                    aRo[i] = ar; aGo[i] = ag; aBo[i] = ab
                    bbo[i] = mp - ar * mr - ag * mg - ab * mb
                }
            }
        } } } }
        let maR = mean(Plane(width: w, height: h, data: aR))
        let maG = mean(Plane(width: w, height: h, data: aG))
        let maB = mean(Plane(width: w, height: h, data: aB))
        let mb = mean(Plane(width: w, height: h, data: bb))

        // Edge-band matting. Near the outline, estimate the item's colour (F) and the background's
        // colour (B) locally from confident pixels on each side, then solve each full-resolution
        // pixel's alpha as how far its colour lies from B towards F. This puts the edge where the
        // photo has it, keeps genuinely mixed pixels partial, and is trusted only where F and B
        // differ clearly; elsewhere the guided-filter result stands.
        let fW = p.map { $0 >= 0.97 ? 1 : 0 }, bW = p.map { $0 <= 0.03 ? 1 : 0 }
        // Colours mix in linear light (lens blur and partial coverage add light), so the
        // projection works on linear values.
        let lin: [Float] = linear ? Linear.toLinear : (0..<256).map { Float($0) / 255 }
        let RL = R.map { lin[Int($0 * 255 + 0.5)] }, GL = G.map { lin[Int($0 * 255 + 0.5)] }, BL = B.map { lin[Int($0 * 255 + 0.5)] }
        // Local colour means at two reaches: near (preferred) and wide (when the model's edge is
        // so soft that no confident pixels are near).
        func means(_ rm: Int) -> [Plane] {
            let dF = fW.boxBlurred(radius: rm), dB = bW.boxBlurred(radius: rm)
            func localMean(_ c: Plane, _ wt: Plane, _ d: Plane) -> Plane {
                Plane.combine((c * wt).boxBlurred(radius: rm), d) { a, dd in dd > 0.01 ? a / dd : -1 }
            }
            return [localMean(RL, fW, dF), localMean(GL, fW, dF), localMean(BL, fW, dF),
                    localMean(RL, bW, dB), localMean(GL, bW, dB), localMean(BL, bW, dB)]
        }
        let near = means(max(4, r * 3)), wide = means(max(8, r * 8))
        let bandRaw = p.map { $0 > 0.03 && $0 < 0.97 ? 1 : 0 }.boxBlurred(radius: r)

        let fw = full.width, fh = full.height
        let sx = Float(w) / Float(fw), sy = Float(h) / Float(fh)
        let inv255: Float = 1.0 / 255.0
        let span = max(0.001, high - low)
        let cMin: Float = linear ? 0.03 : 0.06, cSpan: Float = linear ? 0.08 : 0.12
        // Every plane sampled below has the working size, so each full-resolution pixel works out
        // its four neighbours and weights once and reads all of them with it.
        let planes = [maR, maG, maB, mb, bandRaw, p] + near + wide
        var out = [UInt8](repeating: 0, count: fw * fh)
        planes.withPixelPointers { (P: [UnsafePointer<Float>]) -> Void in
        lin.withUnsafeBufferPointer { linp in
        full.pixels.withUnsafeBufferPointer { px in
            out.withUnsafeMutableBufferPointer { ob in
                let o = ob
                let pAR = P[0], pAG = P[1], pAB = P[2], pB = P[3], pBand = P[4], pP = P[5]
                let nF = (P[6], P[7], P[8]), nB = (P[9], P[10], P[11])
                let wF = (P[12], P[13], P[14]), wB = (P[15], P[16], P[17])
                Parallel.forBands(fh, grain: Parallel.rowGrain(width: fw)) { rows in
                for y in rows {
                    let fy = (Float(y) + 0.5) * sy
                    for x in 0..<fw {
                        let fx = (Float(x) + 0.5) * sx
                        let i = y * fw + x
                        let s = Bilinear(fx, fy, width: w, height: h)
                        let r0 = Float(px[i * 4]) * inv255, g0 = Float(px[i * 4 + 1]) * inv255, b0 = Float(px[i * 4 + 2]) * inv255
                        var q = s.read(pAR) * r0 + s.read(pAG) * g0 + s.read(pAB) * b0 + s.read(pB)
                        let band = s.read(pBand)
                        if band > 0.001 {
                            let useWide = s.read(nF.0) < 0 || s.read(nB.0) < 0
                            let F = useWide ? wF : nF, Bk = useWide ? wB : nB
                            let fr = s.read(F.0), fgc = s.read(F.1), fb = s.read(F.2)
                            let br = s.read(Bk.0), bg = s.read(Bk.1), bbc = s.read(Bk.2)
                            if fr >= 0 && br >= 0 {
                                let er = fr - br, eg = fgc - bg, eb = fb - bbc
                                let c2 = er * er + eg * eg + eb * eb
                                let c = sqrt(c2)
                                if c > cMin {
                                    let lr = linp[Int(px[i * 4])], lg = linp[Int(px[i * 4 + 1])], lb = linp[Int(px[i * 4 + 2])]
                                    var ap = ((lr - br) * er + (lg - bg) * eg + (lb - bbc) * eb) / c2
                                    ap = ap < 0 ? 0 : (ap > 1 ? 1 : ap)
                                    let t = min(1, (c - cMin) / cSpan)
                                    let trustContrast = t * t * (3 - 2 * t)
                                    let pc = s.read(pP)
                                    let m = 2 * pc - 1
                                    let trustBand = 1 - m * m
                                    let wgt = trustContrast * trustBand
                                    q = q * (1 - wgt) + ap * wgt
                                }
                            }
                        }
                        var a = (q - low) / span
                        a = a < 0 ? 0 : (a > 1 ? 1 : a)
                        // Surface fibres caught along the edge (carpet pile, fabric fuzz of the
                        // surface): a pixel that looks exactly like the surface and nothing like
                        // the item is surface, whatever the smooth matte said.
                        if let surface, a > 0, a < 1, band > 0.001,
                           surface.distance(r0, g0, b0) < surface.low * 2,
                           (item.map { $0.distance(r0, g0, b0) > $0.high } ?? false) {
                            a *= 0.15
                        }
                        o[i] = UInt8(a * 255 + 0.5)
                    }
                }
                }
            }
        }
        }
        }
        return out
    }

    static func levels(_ p: Plane, low: Float, high: Float) -> [UInt8] {
        let span = max(0.001, high - low)
        return Plane(width: p.width, height: p.height, data: p.data.map { min(1, max(0, ($0 - low) / span)) }).toBytes()
    }

    static func median(_ v: [Float]) -> Float {
        guard !v.isEmpty else { return 0 }
        var s = v
        s.sort()
        return s[s.count / 2]
    }

    // MARK: Foreground colour estimation

    /// Removes the old background's colour from semi-transparent edge pixels.
    /// Approximate fast foreground colour estimation (Forte & Pitié, 2021): two passes of
    /// "blur fusion", a wide one at working resolution and a narrow one at full resolution.
    public static func foreground(full: RGBAImage, alpha: [UInt8]) -> RGBAImage {
        let fw = full.width, fh = full.height
        let longF = Float(max(fw, fh))
        // Coarse pass at working resolution.
        let k = min(1, 1024 / longF)
        let ww = max(1, Int(Float(fw) * k)), wh = max(1, Int(Float(fh) * k))
        let small = full.resized(width: ww, height: wh)
        let aSmall = Plane(bytes: alpha, width: fw, height: fh).resized(width: ww, height: wh)
        let I = [small.linearChannel(0), small.linearChannel(1), small.linearChannel(2)]
        let r1 = max(2, Int(0.04 * Float(max(ww, wh))))
        let (F1, B1) = blurFusion(I: I, F: I, B: I, alpha: aSmall, radius: r1)

        // Fine pass at full resolution, in strips, only where the matte is partial.
        var out = full
        let px = full.pixels
        let toLin = Linear.toLinear
        let r2 = max(2, Int(0.0025 * longF))
        let strip = 192
        let margin = r2 + 1
        let sx = Float(ww) / Float(fw), sy = Float(wh) / Float(fh)
        var y0 = 0
        while y0 < fh {
            let y1 = min(fh, y0 + strip)
            // Skip strips with no partial alpha.
            var partial = false
            for i in (y0 * fw)..<(y1 * fw) where alpha[i] > 0 && alpha[i] < 255 { partial = true; break }
            if !partial { y0 = y1; continue }
            let ys = max(0, y0 - margin), ye = min(fh, y1 + margin), sh = ye - ys
            let m = fw * sh
            let rowGrain = Parallel.rowGrain(width: fw)
            let a = [Float](unsafeUninitializedCapacity: m) { aBuf, done in
                let ap = aBuf
                Parallel.forBands(sh, grain: rowGrain) { rows in
                    for yy in rows {
                        let row = (ys + yy) * fw
                        for x in 0..<fw { ap[yy * fw + x] = Float(alpha[row + x]) / 255 }
                    }
                }
                done = m
            }
            // Photo colour in linear light, and the coarse pass's item and background colours
            // sampled at each pixel. One pass per channel; each pixel's sample weights are worked
            // out once per pass and used for both planes.
            var Ic = [[Float]](repeating: [Float](repeating: 0, count: m), count: 3)
            var Fc = Ic, Bc = Ic
            for c in 0..<3 {
                let f1 = F1[c].data, b1 = B1[c].data
                Ic[c].withUnsafeMutableBufferPointer { iBuf in Fc[c].withUnsafeMutableBufferPointer { fBuf in
                Bc[c].withUnsafeMutableBufferPointer { bBuf in
                    let ip = iBuf, fp = fBuf, bp = bBuf
                    Parallel.forBands(sh, grain: rowGrain) { rows in
                        for yy in rows {
                            let y = ys + yy
                            let fy = (Float(y) + 0.5) * sy
                            for x in 0..<fw {
                                let i = y * fw + x, j = yy * fw + x
                                let fx = (Float(x) + 0.5) * sx
                                let s = Bilinear(fx, fy, width: ww, height: wh)
                                ip[j] = toLin[Int(px[i * 4 + c])]
                                fp[j] = s.read(f1)
                                bp[j] = s.read(b1)
                            }
                        }
                    }
                } } }
            }
            let aP = Plane(width: fw, height: sh, data: a)
            let (F2, _) = blurFusion(I: Ic.map { Plane(width: fw, height: sh, data: $0) },
                                     F: Fc.map { Plane(width: fw, height: sh, data: $0) },
                                     B: Bc.map { Plane(width: fw, height: sh, data: $0) },
                                     alpha: aP, radius: r2)
            let f20 = F2[0].data, f21 = F2[1].data, f22 = F2[2].data
            out.pixels.withUnsafeMutableBufferPointer { oBuf in
                let op = oBuf
                let top = y0
                Parallel.forBands(y1 - top, grain: rowGrain) { rows in
                    for y in (top + rows.lowerBound)..<(top + rows.upperBound) {
                        let yy = y - ys
                        for x in 0..<fw {
                            let i = y * fw + x
                            let av = alpha[i]
                            if av == 0 || av == 255 { continue }
                            let j = yy * fw + x
                            op[i * 4] = Linear.toSRGB(f20[j])
                            op[i * 4 + 1] = Linear.toSRGB(f21[j])
                            op[i * 4 + 2] = Linear.toSRGB(f22[j])
                        }
                    }
                }
            }
            y0 = y1
        }
        return out
    }

    private static func blurFusion(I: [Plane], F: [Plane], B: [Plane], alpha: Plane, radius r: Int) -> ([Plane], [Plane]) {
        let n = alpha.count
        let blurA = alpha.boxBlurred(radius: r)
        let inv = alpha.map { 1 - $0 }
        let blurInv = inv.boxBlurred(radius: r)
        var Fo: [Plane] = [], Bo: [Plane] = []
        for c in 0..<3 {
            let Fb = Plane.combine((F[c] * alpha).boxBlurred(radius: r), blurA) { x, d in d > 1e-5 ? x / d : 0 }
            let Bb = Plane.combine((B[c] * inv).boxBlurred(radius: r), blurInv) { x, d in d > 1e-5 ? x / d : 0 }
            let al = alpha.data, fb = Fb.data, bb = Bb.data, ic = I[c].data
            let f = [Float](unsafeUninitializedCapacity: n) { fBuf, done in
                let fp = fBuf
                Parallel.forBands(n, grain: 32_768) { range in
                    for i in range {
                        let a = al[i]
                        let v = fb[i] + a * (ic[i] - a * fb[i] - (1 - a) * bb[i])
                        fp[i] = v < 0 ? 0 : (v > 1 ? 1 : v)
                    }
                }
                done = n
            }
            Fo.append(Plane(width: alpha.width, height: alpha.height, data: f))
            Bo.append(Bb)
        }
        return (Fo, Bo)
    }
}

/// Connected regions (4-connected) of a boolean mask. Label 0 is "not in mask".
enum Regions {
    static func label(_ mask: [Bool], width w: Int, height h: Int) -> (labels: [Int32], sizes: [Int]) {
        var labels = [Int32](repeating: 0, count: w * h)
        var sizes: [Int] = [0]
        var stack: [Int32] = []
        stack.reserveCapacity(4096)
        var next: Int32 = 1
        for start in 0..<(w * h) where mask[start] && labels[start] == 0 {
            labels[start] = next
            stack.append(Int32(start))
            var size = 0
            while let t = stack.popLast() {
                let i = Int(t)
                size += 1
                let x = i % w, y = i / w
                if x > 0, mask[i - 1], labels[i - 1] == 0 { labels[i - 1] = next; stack.append(Int32(i - 1)) }
                if x < w - 1, mask[i + 1], labels[i + 1] == 0 { labels[i + 1] = next; stack.append(Int32(i + 1)) }
                if y > 0, mask[i - w], labels[i - w] == 0 { labels[i - w] = next; stack.append(Int32(i - w)) }
                if y < h - 1, mask[i + w], labels[i + w] == 0 { labels[i + w] = next; stack.append(Int32(i + w)) }
            }
            sizes.append(size)
            next += 1
        }
        return (labels, sizes)
    }
}
