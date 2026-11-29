import XCTest
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
@testable import ClearcutCore

final class CoreTests: XCTestCase {

    // MARK: Helpers

    func stepImage(w: Int, h: Int, edgeX: Int, left: (UInt8, UInt8, UInt8), right: (UInt8, UInt8, UInt8)) -> RGBAImage {
        var img = RGBAImage(width: w, height: h, fill: right)
        for y in 0..<h { for x in 0..<edgeX { let i = (y * w + x) * 4; img.pixels[i] = left.0; img.pixels[i + 1] = left.1; img.pixels[i + 2] = left.2 } }
        return img
    }

    // MARK: Orientation and size

    func testOrientationIsAppliedAndSizeKept() throws {
        // A 300 x 200 JPEG tagged "rotate 90" must decode as 200 x 300.
        let img = RGBAImage(width: 300, height: 200, fill: (200, 100, 50))
        let cg = try XCTUnwrap(img.makeOpaqueCGImage())
        let data = NSMutableData()
        let dest = try XCTUnwrap(CGImageDestinationCreateWithData(data, UTType.jpeg.identifier as CFString, 1, nil))
        CGImageDestinationAddImage(dest, cg, [kCGImagePropertyOrientation: 6] as CFDictionary)
        XCTAssertTrue(CGImageDestinationFinalize(dest))
        let size = try XCTUnwrap(ImageIOHelpers.orientedSize(data as Data))
        XCTAssertEqual(size, CGSize(width: 200, height: 300))
        let loaded = try XCTUnwrap(ImageIOHelpers.loadOriented(data as Data))
        XCTAssertEqual(loaded.width, 200)
        XCTAssertEqual(loaded.height, 300)
    }

    func testCompositeKeepsPhotoSize() {
        let photo = RGBAImage(width: 321, height: 207, fill: (90, 90, 90))
        var alpha = [UInt8](repeating: 0, count: 321 * 207)
        for y in 50..<150 { for x in 100..<220 { alpha[y * 321 + x] = 255 } }
        let out = Compositor.render(photo: photo, alpha: alpha, backdrop: .colour(r: 1, g: 1, b: 1, studioLight: true), shadow: ShadowParams())
        XCTAssertEqual(out.width, 321)
        XCTAssertEqual(out.height, 207)
        XCTAssertEqual(out.pixels.count, 321 * 207 * 4)
    }

    func testTransparentExportCarriesAlpha() {
        let photo = RGBAImage(width: 40, height: 30, fill: (10, 20, 30))
        var alpha = [UInt8](repeating: 0, count: 40 * 30)
        alpha[15 * 40 + 20] = 255
        alpha[15 * 40 + 21] = 128
        let out = Compositor.render(photo: photo, alpha: alpha, backdrop: .transparent, shadow: ShadowParams())
        XCTAssertEqual(out.pixels[(15 * 40 + 20) * 4 + 3], 255)
        XCTAssertEqual(out.pixels[(15 * 40 + 21) * 4 + 3], 128)
        XCTAssertEqual(out.pixels[3], 0)
    }

    // MARK: Matting

    func testGuidedRefinementSnapsToTheRealEdge() {
        // Real edge at x = 400 in a 800 x 200 photo. The coarse probability is soft and 6 px off.
        let full = stepImage(w: 800, h: 200, edgeX: 400, left: (30, 30, 160), right: (230, 220, 200))
        let ww = 400, wh = 100
        var prob = Plane(width: ww, height: wh, value: 0)
        for y in 0..<wh { for x in 0..<ww {
            let t = (Float(x) - 203) / 4
            prob.data[y * ww + x] = 1 / (1 + exp(t))
        } }
        let seg = Segmentation(prob: prob, instanceCount: 1, zoomed: false)
        var opts = MatteOptions(); opts.colourEvidence = false
        let m = Matting.refine(full: full, segmentation: seg, options: opts)
        let row = 100 * 800
        // Left of the edge is item, right is background, within one pixel.
        XCTAssertGreaterThan(m.alpha[row + 397], 240)
        XCTAssertLessThan(m.alpha[row + 402], 15)
    }

    func testNoArtificialSteepeningOfGenuineSoftEdges() {
        // A genuinely soft edge (12 px ramp in the photo) should stay soft, not be forced hard.
        var full = RGBAImage(width: 600, height: 60, fill: (230, 230, 230))
        for y in 0..<60 { for x in 0..<600 {
            let t = min(1, max(0, (Float(x) - 294) / 12))
            let v = UInt8(40 * (1 - t) + 230 * t)
            let i = (y * 600 + x) * 4; full.pixels[i] = v; full.pixels[i + 1] = v; full.pixels[i + 2] = v
        } }
        var prob = Plane(width: 300, height: 30, value: 0)
        for y in 0..<30 { for x in 0..<300 { prob.data[y * 300 + x] = 1 / (1 + exp((Float(x) - 150) / 3)) } }
        var opts = MatteOptions(); opts.colourEvidence = false
        let m = Matting.refine(full: full, segmentation: Segmentation(prob: prob, instanceCount: 1, zoomed: false), options: opts)
        let row = 30 * 600
        let partial = (290..<312).filter { m.alpha[row + $0] > 20 && m.alpha[row + $0] < 235 }.count
        XCTAssertGreaterThanOrEqual(partial, 5, "soft edge was hardened")
    }

    func testForegroundEstimationRemovesBackgroundTint() {
        // Red item on green: edge pixels mix red and green. The estimated foreground should be red.
        let w = 200, h = 40
        var photo = RGBAImage(width: w, height: h, fill: (20, 200, 40))
        var alpha = [UInt8](repeating: 0, count: w * h)
        for y in 0..<h { for x in 0..<w {
            let a = min(1, max(0, Float(100 - x) / 6 + 0.5))
            alpha[y * w + x] = UInt8(a * 255)
            let i = (y * w + x) * 4
            photo.pixels[i] = UInt8(220 * a + 20 * (1 - a)); photo.pixels[i + 1] = UInt8(30 * a + 200 * (1 - a)); photo.pixels[i + 2] = UInt8(30 * a + 40 * (1 - a))
        } }
        let fg = Matting.foreground(full: photo, alpha: alpha)
        let i = (20 * w + 100) * 4   // a half-transparent edge pixel
        XCTAssertGreaterThan(Int(fg.pixels[i]), 150, "red should be restored")
        XCTAssertLessThan(Int(fg.pixels[i + 1]), 110, "green spill should be removed")
    }

    func testIslandsAreRemoved() {
        let full = RGBAImage(width: 400, height: 300, fill: (200, 200, 200))
        var prob = Plane(width: 400, height: 300, value: 0)
        for y in 100..<200 { for x in 100..<250 { prob.data[y * 400 + x] = 1 } }
        for y in 20..<24 { for x in 350..<354 { prob.data[y * 400 + x] = 1 } }   // speck
        var opts = MatteOptions(); opts.colourEvidence = false; opts.guidedRefinement = false
        let m = Matting.refine(full: full, segmentation: Segmentation(prob: prob, instanceCount: 1, zoomed: false), options: opts)
        XCTAssertEqual(m.alpha[22 * 400 + 352], 0)
        XCTAssertEqual(m.alpha[150 * 400 + 150], 255)
    }

    func testEmptyMaskFailsLoudly() {
        let full = RGBAImage(width: 100, height: 100, fill: (200, 200, 200))
        let m = Matting.refine(full: full, segmentation: Segmentation(prob: Plane(width: 100, height: 100), instanceCount: 0, zoomed: false))
        if case .failed = m.confidence {} else { XCTFail("expected failure") }
    }

    func testUnsureSegmentationAsksForACheck() {
        // A clean item on a plain floor, which would be "good", but the segmenter couldn't vouch
        // for which side is the item (a close-up neither model confirmed): the customer is asked.
        let full = RGBAImage(width: 200, height: 200, fill: (200, 200, 200))
        var prob = Plane(width: 200, height: 200)
        for y in 50..<150 { for x in 50..<150 { prob.data[y * 200 + x] = 1 } }
        var px = full
        for y in 50..<150 { for x in 50..<150 { let p = (y * 200 + x) * 4; px.pixels[p] = 30; px.pixels[p + 1] = 40; px.pixels[p + 2] = 90 } }
        let sure = Matting.refine(full: px, segmentation: Segmentation(prob: prob, instanceCount: 1, zoomed: false))
        if case .check(let why) = sure.confidence { XCTAssertFalse(why.hasPrefix("Hard to tell")) }
        let unsure = Matting.refine(full: px, segmentation: Segmentation(prob: prob, instanceCount: 1, zoomed: false, unsure: true))
        guard case .check(let why) = unsure.confidence else { return XCTFail("expected a check, got \(unsure.confidence)") }
        XCTAssertTrue(why.hasPrefix("Hard to tell"))
    }

    func testAppleOutlineReplacesScrapsOnlyWhenItHoldsThem() {
        // A white item (x < 120) on a light grey textured surface. The network kept only two seam
        // lines inside the item; Apple's model saw the whole item.
        let w = 200, h = 160
        var img = RGBAImage(width: w, height: h, fill: (205, 200, 195))
        for y in 0..<h { for x in 0..<w {
            let p = (y * w + x) * 4
            if x < 120 { img.pixels[p] = 245; img.pixels[p + 1] = 245; img.pixels[p + 2] = 243 }
            else if (x * 7 + y * 13) % 5 == 0 { img.pixels[p] = 185; img.pixels[p + 1] = 180; img.pixels[p + 2] = 176 }
        } }
        var scraps = Plane(width: w, height: h), whole = Plane(width: w, height: h), surface = Plane(width: w, height: h)
        for y in 0..<h { for x in 0..<w {
            if (x == 40 || x == 80) && y > 10 && y < 150 { scraps.data[y * w + x] = 1 }
            if x < 120 { whole.data[y * w + x] = 1 }
            if x >= 120 { surface.data[y * w + x] = 1 }
        } }
        XCTAssertTrue(Segmenter.appleSeesTheWhole(network: scraps, apple: whole, image: img))
        // Apple's model taking the surface instead: it doesn't hold the seams the network kept.
        XCTAssertFalse(Segmenter.appleSeesTheWhole(network: scraps, apple: surface, image: img))
        // Nor is an outline taken that is no bigger than what the network kept.
        XCTAssertFalse(Segmenter.appleSeesTheWhole(network: whole, apple: whole, image: img))
    }

    // MARK: Shadows

    func testShadowFallsOutsideTheItemAndScalesWithThickness() throws {
        let w = 600, h = 400
        func reach(_ boxW: Int) throws -> Int {
            var alpha = [UInt8](repeating: 0, count: w * h)
            for y in (200 - boxW / 2)..<(200 + boxW / 2) { for x in 250..<350 { alpha[y * w + x] = 255 } }
            let s = try XCTUnwrap(ShadowModel.density(alpha: alpha, width: w, height: h, params: ShadowParams(kind: .flatlay, strength: 0.6, angle: 90)))
            // Distance below the item at which the shadow drops under 2%.
            var y = 200 + boxW / 2
            while y < h - 1 && s[y * w + 300] > 5 { y += 1 }
            return y - (200 + boxW / 2)
        }
        let thin = try reach(10), thick = try reach(160)
        XCTAssertGreaterThan(thin, 0)
        XCTAssertGreaterThan(thick, thin, "thicker items should cast longer shadows")
    }

    func testNoShadowWhenOff() {
        let alpha = [UInt8](repeating: 255, count: 100)
        XCTAssertNil(ShadowModel.density(alpha: alpha, width: 10, height: 10, params: ShadowParams(kind: .none)))
    }

    // MARK: Colour

    func testLinearRoundTrip() {
        for v in 0..<256 {
            XCTAssertEqual(Int(Linear.toSRGB(Linear.toLinear[v])), v, accuracy: 1)
        }
    }

    func testBackdropFillsFrameWithoutDistortion() {
        // A 100 x 100 image covering a 300 x 150 frame is scaled to 300 wide and cropped.
        var src = RGBAImage(width: 100, height: 100, fill: (0, 0, 0))
        for y in 0..<100 { for x in 0..<50 { let i = (y * 100 + x) * 4; src.pixels[i] = 255 } }
        let cg = src.makeOpaqueCGImage()!
        let bg = Compositor.backdropImage(.image(cg), width: 300, height: 150)
        XCTAssertEqual(bg.width, 300)
        XCTAssertEqual(bg.height, 150)
        XCTAssertGreaterThan(bg.pixels[(75 * 300 + 100) * 4], 200)   // left half red
        XCTAssertLessThan(bg.pixels[(75 * 300 + 200) * 4], 50)       // right half black
    }

    // MARK: Touch-up brush

    func testSmartBrushStopsAtAColourEdge() {
        // Grey on the left, brown on the right; a restore stroke started on grey runs across both.
        let w = 120, h = 40
        let photo = stepImage(w: w, h: h, edgeX: 60, left: (150, 150, 150), right: (120, 80, 50))
        var alpha = [UInt8](repeating: 0, count: w * h)
        let ref = Brush.sample(photo, at: CGPoint(x: 30, y: 20), radius: 4)
        let stroke = BrushStroke(points: [CGPoint(x: 0.25, y: 0.5), CGPoint(x: 0.75, y: 0.5)], radius: 10 / 120,
                                 erase: false, reference: ref, tolerance: Brush.smartTolerance)
        Brush.apply([stroke], to: &alpha, width: w, height: h, photo: photo)
        XCTAssertEqual(alpha[20 * w + 40], 255, "grey restored")
        XCTAssertEqual(alpha[20 * w + 80], 0, "brown left alone")
        // The same stroke without the smart test paints both.
        var plain = [UInt8](repeating: 0, count: w * h)
        Brush.apply([BrushStroke(points: stroke.points, radius: stroke.radius, erase: false)], to: &plain, width: w, height: h)
        XCTAssertEqual(plain[20 * w + 80], 255)
    }

    func testBrushReplayMatchesLivePainting() {
        // The touch-up screen paints a dab, then piece by piece; Apply replays the stored stroke.
        let w = 256, h = 128   // powers of two, so the stored fractions are exact
        var live = [UInt8](repeating: 0, count: w * h)
        let pts = [CGPoint(x: 20, y: 30), CGPoint(x: 90, y: 60), CGPoint(x: 160, y: 40)]
        Brush.segment(&live, w, h, from: pts[0], to: pts[0], radius: 7, erase: false, gate: nil)
        Brush.segment(&live, w, h, from: pts[0], to: pts[1], radius: 7, erase: false, gate: nil)
        Brush.segment(&live, w, h, from: pts[1], to: pts[2], radius: 7, erase: false, gate: nil)
        var replay = [UInt8](repeating: 0, count: w * h)
        let s = BrushStroke(points: pts.map { CGPoint(x: $0.x / CGFloat(w), y: $0.y / CGFloat(h)) }, radius: 7 / 256, erase: false)
        Brush.apply([s], to: &replay, width: w, height: h)
        XCTAssertEqual(live, replay)
    }

    // MARK: Network input

    func testDarkPhotoIsBrightenedForTheNetworkAndGoodOneLeftAlone() {
        var dark = [UInt8](repeating: 255, count: 64 * 64 * 4)
        for i in 0..<(64 * 64) { let v = UInt8(10 + (i % 50)); dark[i * 4] = v; dark[i * 4 + 1] = v; dark[i * 4 + 2] = v }
        let lut = CutoutNetwork.exposureCurve(dark)
        XCTAssertNotNil(lut)
        if let lut { XCTAssertGreaterThan(Int(lut[35]), 90) }
        var good = [UInt8](repeating: 255, count: 64 * 64 * 4)
        for i in 0..<(64 * 64) { let v = UInt8(i % 256); good[i * 4] = v; good[i * 4 + 1] = v; good[i * 4 + 2] = v }
        XCTAssertNil(CutoutNetwork.exposureCurve(good))
    }

    func testNetworkAgreementCheck() {
        let a: [Float] = (0..<1000).map { $0 < 500 ? 4 : -4 }
        XCTAssertTrue(CutoutNetwork.agree(a, a))
        let b: [Float] = (0..<1000).map { $0 < 300 ? 4 : -4 }
        XCTAssertFalse(CutoutNetwork.agree(a, b))
        XCTAssertFalse(CutoutNetwork.agree(a.map { _ in Float.nan }, a))
    }

    // MARK: Second opinion

    func testDroppedPartIsRecoveredButShadowIsNot() {
        // Brown surface; the item is a dark block with a grey cuff below it the network missed,
        // and a shadow (darker brown) to its right that the subject finder also included.
        let w = 160, h = 160
        var img = RGBAImage(width: w, height: h, fill: (120, 80, 50))
        var prob = Plane(width: w, height: h, value: 0)
        var vision = Plane(width: w, height: h, value: 0)
        for y in 40..<100 { for x in 50..<110 {
            let i = y * w + x
            img.pixels[i * 4] = 25; img.pixels[i * 4 + 1] = 25; img.pixels[i * 4 + 2] = 28
            prob.data[i] = 1; vision.data[i] = 1
        } }
        for y in 100..<112 { for x in 50..<110 {
            let i = y * w + x
            img.pixels[i * 4] = 150; img.pixels[i * 4 + 1] = 150; img.pixels[i * 4 + 2] = 150
            vision.data[i] = 0.9
        } }
        for y in 40..<100 { for x in 110..<124 {
            let i = y * w + x
            img.pixels[i * 4] = 72; img.pixels[i * 4 + 1] = 48; img.pixels[i * 4 + 2] = 30
            vision.data[i] = 0.9
        } }
        _ = Segmenter.recoverParts(&prob, vision: vision, image: img)
        XCTAssertGreaterThan(prob.data[106 * w + 80], 0.5, "cuff recovered")
        XCTAssertLessThan(prob.data[70 * w + 117], 0.5, "shadow left out")
    }

    func testGreyCanvasCheckAcceptsStripedCloseUpButNotTheFrameOrTheFloor() {
        // A close-up: navy and cream stripes fill the frame except grey concrete in the bottom
        // right. Their average colour is close to the concrete's, their colours are not.
        let w = 120, h = 120
        var img = RGBAImage(width: w, height: h, fill: (0, 0, 0))
        var isFloor = [Bool](repeating: false, count: w * h)
        var seed: UInt32 = 7
        func noise() -> Int { seed = seed &* 1664525 &+ 1013904223; return Int(seed >> 28) - 8 }
        for y in 0..<h { for x in 0..<w {
            let i = y * w + x
            let c: (Int, Int, Int)
            if x >= 70 && y >= 70 { isFloor[i] = true; let v = 128 + noise(); c = (v, v + 2, v + 4) }
            else if (x + y) / 12 % 2 == 0 { c = (35 + noise(), 50, 95) }
            else { c = (220 + noise(), 210, 195) }
            img.pixels[i * 4] = UInt8(c.0); img.pixels[i * 4 + 1] = UInt8(c.1); img.pixels[i * 4 + 2] = UInt8(c.2)
        } }
        // The plain pass kept only a ruler-sized strip; the grey canvas kept the whole garment.
        var plain = Plane(width: w, height: h, value: 0)
        for y in 50..<60 { for x in 0..<w { plain.data[y * w + x] = 1 } }
        let garment = Plane(width: w, height: h, data: isFloor.map { $0 ? 0 : 1 })
        XCTAssertEqual(Segmenter.acceptCanvas(plain: plain, wide: garment, image: img), .accept)
        // The whole frame (the canvas made the photo itself the object).
        XCTAssertEqual(Segmenter.acceptCanvas(plain: plain, wide: Plane(width: w, height: h, value: 1), image: img), .reject)
        // The garment plus a large piece of the concrete.
        var grab = garment
        for y in 70..<h { for x in 70..<105 { grab.data[y * w + x] = 1 } }
        XCTAssertEqual(Segmenter.acceptCanvas(plain: garment, wide: grab, image: img), .reject)
        // Nearly the same as the plain pass.
        XCTAssertEqual(Segmenter.acceptCanvas(plain: garment, wide: garment, image: img), .agree)
    }

    func testOverlapOfTwoMaps() {
        var a = Plane(width: 10, height: 10, value: 0), b = Plane(width: 10, height: 10, value: 0)
        for i in 0..<50 { a.data[i] = 1 }
        for i in 25..<75 { b.data[i] = 1 }
        XCTAssertEqual(Segmenter.overlap(a, b), 25.0 / 75.0, accuracy: 1e-6)
        XCTAssertEqual(Segmenter.overlap(Plane(width: 10, height: 10, value: 0), Plane(width: 10, height: 10, value: 0)), 1)
    }

    func testGreyCanvasCheckRejectsASlabOfPlainSurfaceAboveASmallItem() {
        // Sunglasses-like: a small dark item on grained wood; the canvas pass also took the top
        // 40% of the wood (quality run 57). The slab matches the wood left below the item.
        let w = 120, h = 120
        var img = RGBAImage(width: w, height: h, fill: (0, 0, 0))
        var seed: UInt32 = 11
        func noise() -> Int { seed = seed &* 1664525 &+ 1013904223; return Int(seed >> 27) - 16 }
        var plain = Plane(width: w, height: h, value: 0)
        for y in 0..<h { for x in 0..<w {
            let i = y * w + x
            let item = x >= 40 && x < 80 && y >= 55 && y < 70
            let g = (x / 3) % 2 == 0 ? 12 : -12
            let c = item ? (25, 22, 20) : (168 + g + noise(), 128 + g, 88 + g)
            img.pixels[i * 4] = UInt8(max(0, min(255, c.0))); img.pixels[i * 4 + 1] = UInt8(c.1); img.pixels[i * 4 + 2] = UInt8(c.2)
            if item { plain.data[i] = 1 }
        } }
        var wide = plain
        for y in 0..<48 { for x in 0..<w { wide.data[y * w + x] = 1 } }
        XCTAssertEqual(Segmenter.acceptCanvas(plain: plain, wide: wide, image: img), .reject)
    }

    func testLighterPatchOfDarkGarmentIsNotCutOutButRealGapIs() {
        // Grey concrete; a black garment with a lighter grey patch (a sheen or fold), which is
        // neutral like the floor and about 45% as bright, so it reads as "floor in shadow"; and a
        // real gap showing the floor itself that the network filled in.
        let fw = 640, fh = 480, pw = 320, ph = 240
        var seed: UInt32 = 7
        func noise() -> Int { seed = seed &* 1_664_525 &+ 1_013_904_223; return Int(seed >> 29) - 4 }
        var full = RGBAImage(width: fw, height: fh, fill: (0, 0, 0))
        for y in 0..<fh { for x in 0..<fw {
            let item = x >= 120 && x < 520 && y >= 80 && y < 400
            let patch = x >= 200 && x < 300 && y >= 150 && y < 250
            let gap = x >= 380 && x < 430 && y >= 250 && y < 300
            let c = !item || gap ? (160, 158, 150) : patch ? (70, 70, 66) : (30, 30, 28)
            let i = (y * fw + x) * 4, e = noise()
            full.pixels[i] = UInt8(c.0 + e); full.pixels[i + 1] = UInt8(c.1 + e); full.pixels[i + 2] = UInt8(c.2 + e)
        } }
        var prob = Plane(width: pw, height: ph, value: 0)
        for y in 40..<200 { for x in 60..<260 { prob.data[y * pw + x] = 1 } }
        let m = Matting.refine(full: full, segmentation: Segmentation(prob: prob, instanceCount: 1, zoomed: false))
        XCTAssertEqual(m.alpha[200 * fw + 250], 255, "lighter patch of the garment cut out")
        XCTAssertLessThan(m.alpha[275 * fw + 405], 60, "real gap not cut out")
        XCTAssertEqual(m.alpha[300 * fw + 160], 255, "garment")
    }

    func testFalseHoleIsFilledButRealGapIsKept() {
        // Grey floor; a dark item with two non-solid patches inside it: one where the floor shows
        // through (a real gap) and one that is the item's own slightly lighter material.
        let w = 160, h = 160
        var R = Plane(width: w, height: h, value: 0.5), G = Plane(width: w, height: h, value: 0.5), B = Plane(width: w, height: h, value: 0.5)
        var prob = Plane(width: w, height: h, value: 0)
        for y in 30..<130 { for x in 30..<130 {
            let i = y * w + x
            R.data[i] = 0.12; G.data[i] = 0.11; B.data[i] = 0.10
            prob.data[i] = 1
        } }
        for y in 50..<62 { for x in 50..<62 {
            let i = y * w + x
            R.data[i] = 0.5; G.data[i] = 0.5; B.data[i] = 0.5
            prob.data[i] = 0
        } }
        for y in 90..<110 { for x in 80..<110 {
            let i = y * w + x
            R.data[i] = 0.18; G.data[i] = 0.16; B.data[i] = 0.14
            prob.data[i] = 0.3
        } }
        var fg = prob.data.map { $0 > 0.5 }
        let filled = Matting.fillFalseHoles(R: R, G: G, B: B, prob: &prob, fg: &fg)
        XCTAssertGreaterThan(filled, 0)
        XCTAssertEqual(prob.data[100 * w + 95], 1, "item material filled")
        XCTAssertLessThan(prob.data[56 * w + 56], 0.5, "real gap kept")
        XCTAssertEqual(prob.data[5 * w + 5], 0, "outside untouched")
    }

    func testGradientAndConnectivityCatchFeatheringAndBlotches() {
        let w = 80, h = 80
        var truth = [UInt8](repeating: 0, count: w * h)
        for y in 20..<60 { for x in 20..<60 { truth[y * w + x] = 255 } }
        XCTAssertEqual(Metrics.gradientError(truth, truth, w, h), 0, accuracy: 1e-9)
        XCTAssertEqual(Metrics.connectivityError(truth, truth, w, h), 0, accuracy: 1e-9)
        // Feathered: the same square, blurred.
        let feathered = Plane(bytes: truth, width: w, height: h).boxBlurred(radius: 4).toBytes()
        XCTAssertGreaterThan(Metrics.gradientError(feathered, truth, w, h), 0.001)
        // A separate solid speck outside the item, disconnected from it.
        var speck = truth
        for y in 5..<9 { for x in 5..<9 { speck[y * w + x] = 255 } }
        XCTAssertGreaterThan(Metrics.connectivityError(speck, truth, w, h), 0)
    }

    // MARK: Threading

    /// A photo that sends every matting step to work: a lit, noisy floor, an item whose network
    /// outline is soft and a few pixels off, a strap the network missed, a gap it filled, a dark
    /// patch it left open, and a speck.
    func busyScene() -> (RGBAImage, Segmentation) {
        let fw = 1600, fh = 1200, ww = 800, wh = 600
        var seed: UInt32 = 12345
        func noise() -> Float { seed = seed &* 1_664_525 &+ 1_013_904_223; return Float(seed >> 8) / Float(1 << 24) - 0.5 }
        func ellipse(_ u: Float, _ v: Float) -> Float { ((u - 0.5) / 0.28) * ((u - 0.5) / 0.28) + ((v - 0.5) / 0.32) * ((v - 0.5) / 0.32) }
        func inGap(_ u: Float, _ v: Float) -> Bool { (u - 0.5) * (u - 0.5) + (v - 0.42) * (v - 0.42) < 0.05 * 0.05 }
        func inPatch(_ u: Float, _ v: Float) -> Bool { (u - 0.42) * (u - 0.42) + (v - 0.6) * (v - 0.6) < 0.04 * 0.04 }
        func inStrap(_ u: Float, _ v: Float) -> Bool { u > 0.76 && u < 0.9 && v > 0.48 && v < 0.51 }
        func byte(_ f: Float) -> UInt8 { UInt8(max(0, min(255, f))) }
        var photo = RGBAImage(width: fw, height: fh, fill: (0, 0, 0))
        for y in 0..<fh { for x in 0..<fw {
            let u = (Float(x) + 0.5) / Float(fw), v = (Float(y) + 0.5) / Float(fh)
            let i = (y * fw + x) * 4
            let item = (ellipse(u, v) <= 1 && !inGap(u, v)) || inStrap(u, v)
            if item && inPatch(u, v) {
                let n = noise() * 6
                photo.pixels[i] = byte(15 + n); photo.pixels[i + 1] = byte(20 + n); photo.pixels[i + 2] = byte(60 + n)
            } else if item {
                let n = noise() * 6
                photo.pixels[i] = byte(30 + n); photo.pixels[i + 1] = byte(40 + n); photo.pixels[i + 2] = byte(110 + n)
            } else {
                let l = 0.85 + 0.3 * u, n = noise() * 8
                photo.pixels[i] = byte(150 * l + n); photo.pixels[i + 1] = byte(148 * l + n); photo.pixels[i + 2] = byte(140 * l + n)
            }
        } }
        var prob = Plane(width: ww, height: wh, value: 0)
        for y in 0..<wh { for x in 0..<ww {
            let u = (Float(x) + 0.5) / Float(ww), v = (Float(y) + 0.5) / Float(wh)
            let s = (1 - ellipse(u, v).squareRoot()) * 0.3 * Float(ww)
            var q = 1 / (1 + exp(-(s - 3) / 2))
            if inGap(u, v) { q = 0.9 }
            if inPatch(u, v) { q = 0.5 }
            if inStrap(u, v) && ellipse(u, v) > 1 { q = 0 }
            prob.data[y * ww + x] = q
        } }
        for y in 60..<64 { for x in 80..<84 { prob.data[y * ww + x] = 1 } }
        return (photo, Segmentation(prob: prob, instanceCount: 1, zoomed: false))
    }

    func testThreadedMattingMatchesSingleThread() {
        let (photo, seg) = busyScene()
        let saved = Parallel.threads
        defer { Parallel.threads = saved }
        Parallel.threads = 1
        let m1 = Matting.refine(full: photo, segmentation: seg)
        let f1 = Matting.foreground(full: photo, alpha: m1.alpha)
        Parallel.threads = max(4, saved)
        let m2 = Matting.refine(full: photo, segmentation: seg)
        let f2 = Matting.foreground(full: photo, alpha: m2.alpha)

        XCTAssertEqual(m1.notes["colourEvidence"], 1, "the scene should reach the colour evidence step")
        XCTAssertEqual(m1.notes, m2.notes)
        XCTAssertEqual(m1.confidence, m2.confidence)
        func differences(_ a: [UInt8], _ b: [UInt8]) -> (count: Int, largest: Int) {
            var count = 0, largest = 0
            for i in 0..<min(a.count, b.count) where a[i] != b[i] { count += 1; largest = max(largest, abs(Int(a[i]) - Int(b[i]))) }
            return (count + abs(a.count - b.count), largest)
        }
        let da = differences(m1.alpha, m2.alpha), df = differences(f1.pixels, f2.pixels)
        XCTAssertEqual(da.count, 0, "alpha differs at \(da.count) pixels, by up to \(da.largest)/255")
        XCTAssertEqual(df.count, 0, "foreground colour differs at \(df.count) values, by up to \(df.largest)/255")
        let partial = m1.alpha.filter { $0 > 0 && $0 < 255 }.count
        XCTAssertGreaterThan(partial, 1000, "the scene should have a soft edge for the foreground step")
    }

    func testThreadedBoxBlurMatchesSingleThread() {
        var seed: UInt32 = 99
        let w = 777, h = 333
        var plane = Plane(width: w, height: h)
        for i in 0..<plane.count { seed = seed &* 1_664_525 &+ 1_013_904_223; plane.data[i] = Float(seed >> 8) / Float(1 << 24) }
        let saved = Parallel.threads
        defer { Parallel.threads = saved }
        for r in [1, 5, 40, 500] {
            Parallel.threads = 1
            let one = plane.boxBlurred(radius: r)
            Parallel.threads = max(4, saved)
            let many = plane.boxBlurred(radius: r)
            XCTAssertEqual(one.data, many.data, "radius \(r)")
        }
    }
}
