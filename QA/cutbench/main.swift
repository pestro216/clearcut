import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
import ClearcutCore

// cutbench TESTSET OUTDIR [PHOTOS]
// Runs every cutout method on every ground-truth scene, scores them, renders contact sheets,
// writes report.md + results.json, and fails (exit 1) if the shipping method regressed
// against QA/baseline.json.

let args = CommandLine.arguments
guard args.count >= 3 else { print("usage: cutbench TESTSET OUTDIR [PHOTOS]"); exit(2) }
let testset = URL(fileURLWithPath: args[1]), outDir = URL(fileURLWithPath: args[2])
let photosDir = args.count > 3 ? URL(fileURLWithPath: args[3]) : nil
let fm = FileManager.default
try? fm.createDirectory(at: outDir, withIntermediateDirectories: true)

func loadCG(_ url: URL) -> CGImage? {
    guard let data = try? Data(contentsOf: url) else { return nil }
    return ImageIOHelpers.loadOriented(data)
}
func savePNG(_ img: RGBAImage, _ url: URL, alpha: Bool = false) {
    guard let cg = alpha ? img.makeAlphaCGImage() : img.makeOpaqueCGImage(),
          let d = ImageIOHelpers.encode(cg, type: .png) else { return }
    try? d.write(to: url)
}
func saveJPEG(_ img: RGBAImage, _ url: URL) {
    guard let cg = img.makeOpaqueCGImage(), let d = ImageIOHelpers.encode(cg, type: .jpeg, quality: 0.9) else { return }
    try? d.write(to: url)
}
func memoryMB() -> Double {
    var info = task_vm_info_data_t()
    var count = mach_msg_type_number_t(MemoryLayout<task_vm_info_data_t>.size / MemoryLayout<natural_t>.size)
    let kr = withUnsafeMutablePointer(to: &info) {
        $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) { task_info(mach_task_self_, task_flavor_t(TASK_VM_INFO), $0, &count) }
    }
    return kr == KERN_SUCCESS ? Double(info.ledger_phys_footprint_peak) / 1_048_576 : 0
}
func time<T>(_ f: () throws -> T) rethrows -> (T, Double) {
    let t = Date(); let r = try f(); return (r, Date().timeIntervalSince(t))
}

// Sheet helpers
func blit(_ dst: inout RGBAImage, _ src: RGBAImage, _ x0: Int, _ y0: Int) {
    for y in 0..<src.height where y0 + y < dst.height {
        for x in 0..<src.width where x0 + x < dst.width {
            let s = (y * src.width + x) * 4, d = ((y0 + y) * dst.width + x0 + x) * 4
            dst.pixels[d] = src.pixels[s]; dst.pixels[d + 1] = src.pixels[s + 1]; dst.pixels[d + 2] = src.pixels[s + 2]; dst.pixels[d + 3] = 255
        }
    }
}
func crop(_ img: RGBAImage, cx: Int, cy: Int, size: Int, zoom: Int) -> RGBAImage {
    var out = RGBAImage(width: size * zoom, height: size * zoom, fill: (0, 0, 0))
    let x0 = max(0, min(img.width - size, cx - size / 2)), y0 = max(0, min(img.height - size, cy - size / 2))
    for y in 0..<(size * zoom) {
        for x in 0..<(size * zoom) {
            let sx = x0 + x / zoom, sy = y0 + y / zoom
            let s = (sy * img.width + sx) * 4, d = (y * size * zoom + x) * 4
            out.pixels[d] = img.pixels[s]; out.pixels[d + 1] = img.pixels[s + 1]; out.pixels[d + 2] = img.pixels[s + 2]
        }
    }
    return out
}
func flat(_ fg: RGBAImage, _ alpha: [UInt8], on colour: (Float, Float, Float)) -> RGBAImage {
    Compositor.render(photo: fg, alpha: alpha, backdrop: .colour(r: colour.0, g: colour.1, b: colour.2, studioLight: false),
                      shadow: ShadowParams(kind: .none))
}

// Methods
struct Output { var alpha: [UInt8]; var fg: RGBAImage; var seconds: Double; var confidence: String; var notes: [String: Double] }

func runPrevious(_ cg: CGImage, _ photo: RGBAImage) throws -> Output? {
    // The app before this overhaul: one pass, mask stretched to full size and steepened.
    let (seg, t) = try time { try Segmenter.segment(cg, zoom: false) }
    guard let seg, seg.instanceCount > 0 else { return nil }
    let up = seg.prob.resized(width: photo.width, height: photo.height)
    let k = min(12, max(3, Float(max(photo.width, photo.height)) / 550))
    let a = up.map { min(1, max(0, ($0 - 0.5) * k + 0.5)) }.toBytes()
    return Output(alpha: a, fg: photo, seconds: t, confidence: "", notes: [:])
}
func runModelOnly(_ cg: CGImage, _ photo: RGBAImage) throws -> Output? {
    let (seg, t) = try time { try Segmenter.segment(cg, zoom: false) }
    guard let seg, seg.instanceCount > 0 else { return nil }
    return Output(alpha: seg.prob.resized(width: photo.width, height: photo.height).toBytes(), fg: photo, seconds: t, confidence: "", notes: [:])
}
/// The surface learned so far, carried from photo to photo as the app does within a batch.
var batchSurface: SurfaceModel?
var lastFailure = ""
/// The cutout network (BiRefNet Lite), from CLEARCUT_MODEL. Without it "new" falls back to Apple's model.
let networkLoadStart = Date()
let network = CutoutNetwork.bundled()
let networkLoadSeconds = Date().timeIntervalSince(networkLoadStart)
print(network == nil ? "Cutout network: not available, using Apple's model" : "Cutout network loaded in \(fmt(networkLoadSeconds, 1)) s")
var networkProbe = ""
if let network, let probeDir = try? FileManager.default.contentsOfDirectory(atPath: CommandLine.arguments[1]).sorted().first,
   let cg = loadCG(URL(fileURLWithPath: CommandLine.arguments[1]).appendingPathComponent(probeDir).appendingPathComponent("photo.jpg")) {
    let t0 = Date()
    if let p = try? network.probability(of: cg) {
        let r = network.lastOutputRange
        let area = Float(p.data.filter { $0 > 0.5 }.count) / Float(p.count)
        networkProbe = "Network probe on \(probeDir): raw output \(fmt(Double(r.min), 3)) to \(fmt(Double(r.max), 3)), mean \(fmt(Double(r.mean), 3)); item area \(fmt(Double(area) * 100, 1))%; one pass \(fmt(Date().timeIntervalSince(t0), 2)) s.\n\n"
        print(networkProbe)
    }
}

func runNetworkOnly(_ cg: CGImage, _ photo: RGBAImage) throws -> Output? {
    guard let network else { return nil }
    let (seg, t) = try time { try Segmenter.segment(cg, zoom: false, network: network) }
    guard let seg, seg.instanceCount > 0 else { return nil }
    return Output(alpha: seg.prob.resized(width: photo.width, height: photo.height).toBytes(), fg: photo, seconds: t, confidence: "", notes: [:])
}
func runNew(_ cg: CGImage, _ photo: RGBAImage, zoom: Bool = true, colour: Bool = true, guided: Bool = true, linear: Bool = true,
            surface: Bool = false, useNetwork: Bool = true, tweak: (inout MatteOptions) -> Void = { _ in }) throws -> Output? {
    let start = Date()
    let runsBefore = network?.runCount ?? 0
    guard let seg = try Segmenter.segment(cg, zoom: zoom, network: useNetwork ? network : nil) else { return nil }
    let tSeg = Date()
    var o = MatteOptions(); o.colourEvidence = colour; o.guidedRefinement = guided; o.linearEdges = linear
    o.surfaceEvidence = surface; o.surface = surface ? batchSurface : nil
    tweak(&o)
    let m = Matting.refine(full: photo, segmentation: seg, options: o)
    let tMatte = Date()
    if surface, let l = m.learnedSurface { batchSurface = l }
    if case .failed(let why) = m.confidence { lastFailure = why; return nil }
    let fg = Matting.foreground(full: photo, alpha: m.alpha)
    let conf: String
    switch m.confidence { case .good: conf = "good"; case .check(let s): conf = "check: \(s)"; case .failed(let s): conf = "failed: \(s)" }
    // Where the time goes: segmentation (network passes and the second opinion), matting, colour.
    var notes = m.notes
    for (k, v) in seg.notes { notes[k] = v }
    notes["secSegment"] = tSeg.timeIntervalSince(start)
    notes["secMatting"] = tMatte.timeIntervalSince(tSeg)
    notes["secForeground"] = Date().timeIntervalSince(tMatte)
    notes["networkPasses"] = Double((network?.runCount ?? 0) - runsBefore)
    return Output(alpha: m.alpha, fg: fg, seconds: Date().timeIntervalSince(start), confidence: conf, notes: notes)
}

let allMethods: [(String, (CGImage, RGBAImage) throws -> Output?)] = [
    ("Apple model only", runModelOnly),
    ("previous app", { try runNew($0, $1, useNetwork: false) }),
    ("BiRefNet only", runNetworkOnly),
    ("edges: tight levels", { try runNew($0, $1, tweak: { $0.levelsLow = 0.10; $0.levelsHigh = 0.90 }) }),
    ("edges: radius 3", { try runNew($0, $1, tweak: { $0.guidedRadius = 3 }) }),
    ("edges: radius 3, tight levels", { try runNew($0, $1, tweak: { $0.guidedRadius = 3; $0.levelsLow = 0.10; $0.levelsHigh = 0.90 }) }),
    ("edges: radius 8, finer eps", { try runNew($0, $1, tweak: { $0.guidedRadius = 8; $0.guidedEps = 0.0008 }) }),
    ("new", { try runNew($0, $1) }),
]
let shipping = "new"
// The surface-and-colour matrix (QA/make_matrix.py) runs only the shipping method, skips the
// regression baseline (its scenes are not in it) and draws sheets only for weak results.
let env = ProcessInfo.processInfo.environment
let shippingOnly = env["CUTBENCH_SHIPPING_ONLY"] == "1"
let methods = shippingOnly ? allMethods.filter { $0.0 == shipping } : allMethods
let sheetBelow = env["CUTBENCH_SHEET_BELOW"].flatMap(Double.init)

var results: [String: [String: MatteScores]] = [:]
var timings: [String: [String: Double]] = [:]
var confidences: [String: String] = [:]
var report = "# Cutout quality report\n\n" + (network == nil ? "Cutout network not loaded: \"new\" is Apple's model with refinement.\n\n" : "Cutout network: BiRefNet Lite 1024 (Core ML, CPU), loaded in \(fmt(networkLoadSeconds, 1)) s.\n\n") + networkProbe
report += "Generated \(ISO8601DateFormatter().string(from: Date())). Lower is better for errors; higher for IoU and boundary F.\n\n"

// The app's default photographic surface, for realistic finished renders.
let surfaceCG = loadCG(URL(fileURLWithPath: "Clearcut/Backdrops/dark_wood.jpg"))
let lightSurfaceCG = loadCG(URL(fileURLWithPath: "Clearcut/Backdrops/white_stucco.jpg"))
var failedScenes: [String] = []
var failedWhy: [String] = []
let cases = ((try? fm.contentsOfDirectory(atPath: testset.path)) ?? []).filter { !$0.hasPrefix(".") }.sorted()
let testBackdrop: (Float, Float, Float) = (0.36, 0.55, 0.30)   // green: makes halos obvious
var peakMB = 0.0

for name in cases {
    let dir = testset.appendingPathComponent(name)
    guard let cg = loadCG(dir.appendingPathComponent("photo.jpg")),
          let photo = RGBAImage(cgImage: cg),
          let aCG = loadCG(dir.appendingPathComponent("alpha.png")),
          let fCG = loadCG(dir.appendingPathComponent("fg.png")),
          let refFG = RGBAImage(cgImage: fCG) else { print("skip \(name)"); continue }
    let ref = ImageIOHelpers.grayBytes(aCG, width: photo.width, height: photo.height)
    let backdrop = Compositor.backdropImage(.colour(r: testBackdrop.0, g: testBackdrop.1, b: testBackdrop.2, studioLight: false),
                                            width: photo.width, height: photo.height)
    var outputs: [String: Output] = [:]
    if name.hasPrefix("10_") {
        let dbg = outDir
        Matting.debugHook = { label, plane in
            let img = ImageIOHelpers.grayImage(plane.toBytes(), width: plane.width, height: plane.height)
            if let img, let d = ImageIOHelpers.encode(img, type: .png) { try? d.write(to: dbg.appendingPathComponent("debug_\(name)_\(label).png")) }
        }
        _ = try? runNew(cg, photo)
        Matting.debugHook = nil
    }
    for (mname, run) in methods {
        guard let o = try? run(cg, photo) else {
            print("\(name) \(mname): no result")
            if mname == shipping { failedScenes.append(name); failedWhy.append(lastFailure.isEmpty ? "no item found" : lastFailure) }
            lastFailure = ""
            continue
        }
        outputs[mname] = o
        let s = Metrics.score(alpha: o.alpha, reference: ref, width: photo.width, height: photo.height, photo: photo,
                              foreground: o.fg, referenceForeground: refFG, testBackdrop: backdrop)
        results[name, default: [:]][mname] = s
        timings[name, default: [:]][mname] = o.seconds
        peakMB = max(peakMB, memoryMB())
        if mname == shipping {
            confidences[name] = o.confidence
            print("NOTES \(name): " + o.notes.sorted { $0.key < $1.key }.map { "\($0.key)=\(String(format: "%.3g", $0.value))" }.joined(separator: " "))
        }
        print(String(format: "%@ | %@ | IoU %.4f BF %.3f bandMAE %.3f missed %.4f kept %.4f dE %.2f dE95 %.2f grad %.2f conn %.2f | %.2fs",
                     name, mname, s.iou, s.boundaryF, s.bandMAE, s.missedItem, s.keptBackground, s.edgeDeltaE, s.edgeDeltaE95,
                     s.gradient ?? -1, s.connectivity ?? -1, o.seconds))
    }

    // Contact sheet: truth, previous, new on the green test backdrop + a zoom on the worst edge spot of "new".
    guard let new = outputs[shipping], let prev = outputs["previous app"] ?? (shippingOnly ? new : nil) else { continue }
    if let sheetBelow, let s = results[name]?[shipping], s.iou >= sheetBelow { continue }
    let truthC = flat(refFG, ref, on: testBackdrop), prevC = flat(prev.fg, prev.alpha, on: testBackdrop), newC = flat(new.fg, new.alpha, on: testBackdrop)
    var worst = 0, wx = photo.width / 2, wy = photo.height / 2
    let band = 6
    for y in stride(from: band, to: photo.height - band, by: 2) {
        for x in stride(from: band, to: photo.width - band, by: 2) {
            let i = y * photo.width + x
            let r = Int(ref[i])
            if r > 10 && r < 245 {
                let e = abs(Int(new.alpha[i]) - r)
                if e > worst { worst = e; wx = x; wy = y }
            }
        }
    }
    let tw = 560, th = Int(Double(tw) * Double(photo.height) / Double(photo.width))
    let zs = 140, zz = 4
    var sheet = RGBAImage(width: tw * 4 + 50, height: th + zs * zz + 30, fill: (245, 243, 238))
    blit(&sheet, photo.resized(width: tw, height: th), 10, 10)
    blit(&sheet, truthC.resized(width: tw, height: th), 20 + tw, 10)
    blit(&sheet, prevC.resized(width: tw, height: th), 30 + tw * 2, 10)
    blit(&sheet, newC.resized(width: tw, height: th), 40 + tw * 3, 10)
    blit(&sheet, crop(photo, cx: wx, cy: wy, size: zs, zoom: zz), 10, th + 20)
    blit(&sheet, crop(truthC, cx: wx, cy: wy, size: zs, zoom: zz), 20 + tw, th + 20)
    blit(&sheet, crop(prevC, cx: wx, cy: wy, size: zs, zoom: zz), 30 + tw * 2, th + 20)
    blit(&sheet, crop(newC, cx: wx, cy: wy, size: zs, zoom: zz), 40 + tw * 3, th + 20)
    saveJPEG(sheet, outDir.appendingPathComponent("sheet_\(name).jpg"))

    // A finished look: new cutout on a timber-coloured surface with the flatlay shadow.
    let finished = Compositor.render(photo: photo, alpha: new.alpha,
                                     backdrop: surfaceCG.map { .image($0) } ?? .colour(r: 0.55, g: 0.27, b: 0.15, studioLight: false),
                                     shadow: ShadowParams())
    saveJPEG(finished.resized(width: 1200, height: Int(1200.0 * Double(photo.height) / Double(photo.width))),
             outDir.appendingPathComponent("finished_\(name).jpg"))
    if let light = lightSurfaceCG {
        let onLight = Compositor.render(photo: photo, alpha: new.alpha, backdrop: .image(light), shadow: ShadowParams())
        saveJPEG(onLight.resized(width: 1200, height: Int(1200.0 * Double(photo.height) / Double(photo.width))),
                 outDir.appendingPathComponent("finished_light_\(name).jpg"))
    }
}

// Full export path on the largest scene: time and memory.
if let big = cases.last(where: { $0.hasPrefix("11_") }), let cg = loadCG(testset.appendingPathComponent(big).appendingPathComponent("photo.jpg")),
   let photo = RGBAImage(cgImage: cg), let o = try? runNew(cg, photo) {
    let before = memoryMB()
    let t0 = Date()
    let out = Compositor.render(photo: photo, alpha: o.alpha, backdrop: surfaceCG.map { .image($0) } ?? .transparent, shadow: ShadowParams())
    let jpg = out.makeOpaqueCGImage().flatMap { ImageIOHelpers.encode($0, type: .jpeg, quality: 0.95) }
    let dt = Date().timeIntervalSince(t0)
    report += "\n## Full-resolution export check\n\n\(big): \(photo.width) x \(photo.height) in, \(out.width) x \(out.height) out (same size), cutout \(fmt(o.seconds, 2)) s, compositing and JPEG \(fmt(dt, 2)) s, JPEG \(fmt(Double(jpg?.count ?? 0) / 1_048_576, 1)) MB, peak memory so far \(fmt(max(before, memoryMB()), 0)) MB.\n"
    peakMB = max(peakMB, memoryMB())
}

// Report tables
func fmt(_ v: Double, _ d: Int) -> String { String(format: "%.\(d)f", v) }
report += "## Shipping method by scene\n\n| Scene | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% | Gradient | Connectivity | Time | Confidence |\n|---|---|---|---|---|---|---|---|---|---|---|---|\n"
for name in cases {
    guard let s = results[name]?[shipping] else { continue }
    report += "| \(name) | \(fmt(s.iou, 4)) | \(fmt(s.boundaryF, 3)) | \(fmt(s.bandMAE, 3)) | \(fmt(s.missedItem * 100, 2))% | \(fmt(s.keptBackground * 100, 2))% | \(fmt(s.edgeDeltaE, 2)) | \(fmt(s.edgeDeltaE95, 2)) | \(fmt(s.gradient ?? 0, 2)) | \(fmt(s.connectivity ?? 0, 2)) | \(fmt(timings[name]?[shipping] ?? 0, 2)) s | \(confidences[name] ?? "") |\n"
}
report += "\n## Methods compared (mean over scenes)\n\n| Method | IoU | Boundary F | Edge alpha error | Missed item | Kept background | Edge ΔE | Edge ΔE 95% |\n|---|---|---|---|---|---|---|---|\n"
for (mname, _) in methods {
    let all = cases.compactMap { results[$0]?[mname] }
    guard !all.isEmpty else { continue }
    func avg(_ f: (MatteScores) -> Double) -> Double { all.map(f).reduce(0, +) / Double(all.count) }
    report += "| \(mname) | \(fmt(avg { $0.iou }, 4)) | \(fmt(avg { $0.boundaryF }, 3)) | \(fmt(avg { $0.bandMAE }, 3)) | \(fmt(avg { $0.missedItem } * 100, 2))% | \(fmt(avg { $0.keptBackground } * 100, 2))% | \(fmt(avg { $0.edgeDeltaE }, 2)) | \(fmt(avg { $0.edgeDeltaE95 }, 2)) |\n"
}
if !failedScenes.isEmpty {
    report += "\n**No cutout produced** (Apple's model found no subject; the app keeps these as originals and flags them): " + failedScenes.joined(separator: ", ") + ". Not included in the means above.\n"
    report += "\n## Why no cutout\n\n| Scene | Reason |\n|---|---|\n"
    for (n, why) in zip(failedScenes, failedWhy) { report += "| \(n) | \(why) |\n" }
}
report += "\nPeak memory of the whole benchmark process: \(fmt(peakMB, 0)) MB.\n"

// Real photos without reference masks. They are one batch: the surface is learned afresh.
batchSurface = nil
if let photosDir, let files = try? fm.contentsOfDirectory(atPath: photosDir.path) {
    let imgs = files.filter { ["jpg", "jpeg", "heic", "png"].contains(($0 as NSString).pathExtension.lowercased()) }.sorted()
    if !imgs.isEmpty {
        report += "\n## Real photos (no reference mask)\n\n| Photo | Item area | Soft edge share | Edge width | Pieces | Time | Confidence |\n|---|---|---|---|---|---|---|\n"
        for f in imgs {
            guard let cg = loadCG(photosDir.appendingPathComponent(f)), let photo = RGBAImage(cgImage: cg) else { continue }
            let tw = 600, th = Int(600.0 * Double(photo.height) / Double(photo.width))
            guard let o = try? runNew(cg, photo) else {
                report += "| \(f) | none | | | | | \(lastFailure.isEmpty ? "no item found" : lastFailure) |\n"
                lastFailure = ""
                var sheet = RGBAImage(width: tw + 20, height: th + 20, fill: (245, 243, 238))
                blit(&sheet, photo.resized(width: tw, height: th), 10, 10)
                saveJPEG(sheet, outDir.appendingPathComponent("real_\(f).jpg"))
                continue
            }
            let b = Metrics.blind(alpha: o.alpha, width: photo.width, height: photo.height)
            report += "| \(f) | \(fmt(b.area * 100, 1))% | \(fmt(b.softEdgeShare * 100, 1))% | \(fmt(b.edgeWidthPx, 1)) px | \(b.pieces) | \(fmt(o.seconds, 2)) s | \(o.confidence) |\n"
            let finished = Compositor.render(photo: photo, alpha: o.alpha,
                                             backdrop: surfaceCG.map { .image($0) } ?? .colour(r: 0.55, g: 0.27, b: 0.15, studioLight: false),
                                             shadow: ShadowParams())
            var maskImg = RGBAImage(width: photo.width, height: photo.height, fill: (0, 0, 0))
            for i in 0..<(photo.width * photo.height) { let v = o.alpha[i]; maskImg.pixels[i * 4] = v; maskImg.pixels[i * 4 + 1] = v; maskImg.pixels[i * 4 + 2] = v }
            // Edge spots: tiles with the most part-transparent pixels, which is where fringes show.
            let tile = max(32, max(photo.width, photo.height) / 24)
            var scored: [(Int, Int, Int)] = []
            var ty = 0
            while ty + tile <= photo.height {
                var tx = 0
                while tx + tile <= photo.width {
                    var n = 0
                    for y in stride(from: ty, to: ty + tile, by: 2) { for x in stride(from: tx, to: tx + tile, by: 2) { let v = o.alpha[y * photo.width + x]; if v > 20 && v < 235 { n += 1 } } }
                    scored.append((n, tx + tile / 2, ty + tile / 2))
                    tx += tile
                }
                ty += tile
            }
            var spots: [(Int, Int)] = []
            for c in scored.sorted(by: { $0.0 > $1.0 }) where c.0 > 0 {
                if spots.allSatisfy({ abs($0.0 - c.1) > tile * 3 || abs($0.1 - c.2) > tile * 3 }) { spots.append((c.1, c.2)) }
                if spots.count == 3 { break }
            }
            let zs = 100, zz = 2
            var sheet = RGBAImage(width: tw * 3 + 40, height: th + 30 + zs * zz * 2 + 10, fill: (245, 243, 238))
            blit(&sheet, photo.resized(width: tw, height: th), 10, 10)
            blit(&sheet, maskImg.resized(width: tw, height: th), 20 + tw, 10)
            blit(&sheet, finished.resized(width: tw, height: th), 30 + tw * 2, 10)
            for (k, sp) in spots.enumerated() {
                blit(&sheet, crop(photo, cx: sp.0, cy: sp.1, size: zs, zoom: zz), 10 + k * (zs * zz + 10), th + 20)
                blit(&sheet, crop(finished, cx: sp.0, cy: sp.1, size: zs, zoom: zz), 10 + k * (zs * zz + 10), th + 30 + zs * zz)
            }
            saveJPEG(sheet, outDir.appendingPathComponent("real_\(f).jpg"))
        }
    }
}

// Save results and check for regressions.
struct Out: Codable { var scores: [String: [String: MatteScores]]; var timings: [String: [String: Double]] }
let enc = JSONEncoder(); enc.outputFormatting = [.prettyPrinted, .sortedKeys]
try? enc.encode(Out(scores: results, timings: timings)).write(to: outDir.appendingPathComponent("results.json"))
var candidate: [String: MatteScores] = [:]
for name in cases { if let s = results[name]?[shipping] { candidate[name] = s } }
try? enc.encode(candidate).write(to: outDir.appendingPathComponent("baseline_candidate.json"))

var failures: [String] = []
let baselineURL = testset.deletingLastPathComponent().appendingPathComponent("baseline.json")
let repoBaseline = URL(fileURLWithPath: "QA/baseline.json")
if !shippingOnly, let data = (try? Data(contentsOf: repoBaseline)) ?? (try? Data(contentsOf: baselineURL)),
   let base = try? JSONDecoder().decode([String: MatteScores].self, from: data) {
    for (name, b) in base {
        guard let s = candidate[name] else { failures.append("\(name): no result"); continue }
        if s.iou < b.iou - 0.01 { failures.append("\(name): IoU \(fmt(s.iou, 4)) < \(fmt(b.iou, 4))") }
        if s.boundaryF < b.boundaryF - 0.03 { failures.append("\(name): boundary F \(fmt(s.boundaryF, 3)) < \(fmt(b.boundaryF, 3))") }
        if s.edgeDeltaE > b.edgeDeltaE * 1.15 + 0.3 { failures.append("\(name): edge ΔE \(fmt(s.edgeDeltaE, 2)) > \(fmt(b.edgeDeltaE, 2))") }
        if s.missedItem > b.missedItem + 0.01 { failures.append("\(name): missed item rose") }
        if s.keptBackground > b.keptBackground + 0.01 { failures.append("\(name): kept background rose") }
    }
    report += failures.isEmpty ? "\n**Regression check: passed** against QA/baseline.json.\n" : "\n**Regression check: FAILED**\n\n" + failures.map { "- \($0)" }.joined(separator: "\n") + "\n"
} else {
    report += "\nNo baseline yet; baseline_candidate.json can be committed as QA/baseline.json.\n"
}
try? report.write(to: outDir.appendingPathComponent("report.md"), atomically: true, encoding: .utf8)
print(report)
exit(failures.isEmpty ? 0 : 1)
