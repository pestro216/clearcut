import Foundation
import CoreGraphics
import CoreML

/// BiRefNet Lite (Zheng et al., "Bilateral Reference for High-Resolution Dichotomous Image
/// Segmentation", 2024; MIT licence), converted to Core ML by the birefnet-lite-coreml project
/// (MIT). A network trained specifically to separate an object from its background with accurate,
/// soft edges, unlike Apple's general subject finder, which predicts on a coarse grid.
///
/// Contract of the converted model: input `image`, Float32 1x3x1024x1024, RGB 0...1 normalised
/// with the ImageNet mean and deviation; output `mask_logits`, Float32 1x1x1024x1024, logits.
///
/// Speed. The conversion recommends the CPU, because reduced-precision hardware can change the
/// result. The CPU is also the slowest place to run it. In the app (`accelerate`), the phone's
/// Neural Engine is tried, but only trusted after a check: on the
/// first photo the fast copy runs, is unloaded, and then the CPU copy runs on the same input. Only
/// one copy is ever in memory (two at once pushed an iPhone 11 past its limit on 25 Nov 2026). The
/// fast copy is used from then on only if the two agree (same outline, near-identical values). The
/// verdict is remembered per iOS version. Any later fast output that is not sane (NaN, flat) falls
/// back to the CPU for good. The test bench stays on the CPU, so its numbers are stable.
public final class CutoutNetwork: @unchecked Sendable {
    public static let side = 1024
    private let compiledURL: URL
    private let accelerate: Bool
    /// The one model currently loaded, and the hardware it was loaded for.
    private var model: MLModel?
    private var modelUnits: MLComputeUnits?
    private var inputName = "image"
    private var outputName = "mask_logits"
    private let lock = NSLock()
    /// Range and mean of the last raw output, for the quality report.
    public private(set) var lastOutputRange: (min: Float, max: Float, mean: Float) = (0, 0, 0)
    /// Whether the last run used the Neural Engine or GPU, and how long the network itself took (seconds).
    public private(set) var lastRunAccelerated = false
    public private(set) var lastSeconds: Double = 0
    /// How many predictions this network has made (each pass of a photo is one), for the test bench.
    public private(set) var runCount = 0
    /// Whether the last photo was brightened or given more contrast before the network saw it.
    public private(set) var lastExposureCorrected = false

    /// Loads a compiled model (.mlmodelc), or compiles an .mlpackage first (used by the test bench).
    public init(url: URL, accelerate: Bool = false) throws {
        var compiled = url
        if url.pathExtension == "mlpackage" || url.pathExtension == "mlmodel" {
            compiled = try MLModel.compileModel(at: url)
        }
        compiledURL = compiled
        self.accelerate = accelerate
        // Load the CPU copy now so a broken file fails here, not on the first photo. It is
        // unloaded straight away in the app; the fast copy is loaded when the first photo runs.
        let first = try MLModel(contentsOf: compiled, configuration: CutoutNetwork.config(.cpuOnly))
        let inputs = first.modelDescription.inputDescriptionsByName
        let outputs = first.modelDescription.outputDescriptionsByName
        inputName = inputs["image"] != nil ? "image" : (inputs.keys.sorted().first ?? "image")
        outputName = outputs["mask_logits"] != nil ? "mask_logits" : (outputs.keys.sorted().first ?? "mask_logits")
        if !accelerate { model = first; modelUnits = .cpuOnly }
    }

    private static func config(_ units: MLComputeUnits) -> MLModelConfiguration {
        let config = MLModelConfiguration()
        config.computeUnits = units
        return config
    }

    /// The loaded model for this hardware, loading it (and unloading any other) if needed.
    private func loaded(_ units: MLComputeUnits) throws -> MLModel {
        if let m = model, modelUnits == units { return m }
        model = nil; modelUnits = nil
        let m = try MLModel(contentsOf: compiledURL, configuration: CutoutNetwork.config(units))
        model = m; modelUnits = units
        return m
    }

    /// Whether the app tries the Neural Engine. Off since 26 Nov 2026: on Mathew's iPhone 11 the
    /// first-photo check closed the app every time it ran (GPU twice, Neural Engine twice; the
    /// Neural Engine sat about 35 s on the first photo first, compiling, then was killed). A user's
    /// first photo must never crash, so the CPU is used everywhere. To revisit: measure peak
    /// memory of a Neural Engine load on a phone with more memory, and only try it where headroom
    /// clearly allows.
    /// Experimental branch (28 Nov 2026): on again, to see whether the iPhone 11 copes now that
    /// the rest of the pipeline holds less (one network pass per photo, Apple's finder unloaded
    /// before the network). The guard below still applies: a crash during the check means the
    /// CPU from the next launch on. `main` keeps it off.
    public static let useAcceleration = true

    /// The model bundled with the app, if present.
    public static func bundled() -> CutoutNetwork? {
        if let u = Bundle.main.url(forResource: "BiRefNetLite", withExtension: "mlmodelc"),
           let n = try? CutoutNetwork(url: u, accelerate: useAcceleration) {
            return n
        }
        if let p = ProcessInfo.processInfo.environment["CLEARCUT_MODEL"], let n = try? CutoutNetwork(url: URL(fileURLWithPath: p)) {
            return n
        }
        return nil
    }

    /// Frees the loaded model and the working memory it holds on to after a prediction (well over
    /// a gigabyte for this network). It is loaded again, from the compiled cache, when next needed.
    public func unload() {
        lock.lock()
        model = nil
        modelUnits = nil
        lock.unlock()
    }

    // MARK: Hardware trust

    /// Fast hardware to try: the Neural Engine, with the CPU for any layer it can't run. The GPU
    /// is not offered: on Mathew's iPhone 11 it went over the memory limit twice (25 and 26 Nov
    /// 2026), and the GPU is the part that holds a large working copy in app memory.
    static let fastOptions: [(units: MLComputeUnits, name: String)] = [(.cpuAndNeuralEngine, "ane")]

    private static func trustKey(_ name: String) -> String {
        // v4 (28 Nov 2026): ignores the verdict stored by the 26 Nov crashes, for one more try.
        "network.fast.v4." + name + "." + ProcessInfo.processInfo.operatingSystemVersionString
    }

    /// nil: not checked yet on this iOS version. true/false: the verdict.
    static func trust(_ name: String) -> Bool? { UserDefaults.standard.object(forKey: trustKey(name)) as? Bool }
    static func setTrust(_ name: String, _ ok: Bool) { UserDefaults.standard.set(ok, forKey: trustKey(name)) }

    /// Whether the Neural Engine is in use, in plain words, for the About screen.
    public static var hardwareStatus: String {
        guard useAcceleration, let fast = fastOptions.first else { return "Off. The cutout network runs on the main processor." }
        let state: String
        switch trust(fast.name) {
        case nil: state = "Not tried yet. The first photo of the next batch checks it, which can take a minute or two."
        case true?: state = "In use. It passed its check against the main processor."
        case false?: state = "Not used. It failed its check, or the app closed during it, so photos use the main processor."
        }
        guard let last = lastPass else { return state }
        return state + String(format: "\nLast photo's network pass: %.1f s on the %@.", last.seconds,
                              last.accelerated ? "Neural Engine" : "main processor")
    }

    /// The most recent prediction in this app session, for the About screen.
    nonisolated(unsafe) public private(set) static var lastPass: (seconds: Double, accelerated: Bool)?

    /// The fast hardware to use or check next, or nil when every option has failed its check.
    static var fastCandidate: (units: MLComputeUnits, name: String)? {
        fastOptions.first { trust($0.name) != false }
    }
    /// Two raw outputs describe the same cutout: the outlines overlap almost entirely and the
    /// probabilities differ by very little on average.
    static func agree(_ a: [Float], _ b: [Float]) -> Bool {
        guard a.count == b.count, !a.isEmpty, sane(a) else { return false }
        let m = agreement(a, b)
        return m.iou > 0.985 && m.diff < 0.02
    }

    /// Outline overlap (intersection over union at one half) and mean probability difference.
    static func agreement(_ a: [Float], _ b: [Float]) -> (iou: Double, diff: Double) {
        guard a.count == b.count, !a.isEmpty else { return (0, 1) }
        let pa = probabilities(a), pb = probabilities(b)
        var inter = 0, uni = 0
        var diff: Double = 0
        for i in 0..<pa.count {
            let x = pa[i] > 0.5, y = pb[i] > 0.5
            if x && y { inter += 1 }
            if x || y { uni += 1 }
            diff += Double(abs(pa[i] - pb[i]))
        }
        let iou = uni == 0 ? 1 : Double(inter) / Double(uni)
        return (iou, diff / Double(pa.count))
    }

    static func sane(_ raw: [Float]) -> Bool {
        var lo = Float.greatestFiniteMagnitude, hi = -Float.greatestFiniteMagnitude
        for v in raw {
            if !v.isFinite { return false }
            lo = min(lo, v); hi = max(hi, v)
        }
        return hi - lo > 1e-3
    }

    /// The output is documented as logits, but if every value already lies in 0...1 it is a
    /// probability; applying the sigmoid again would push everything over one half.
    static func probabilities(_ raw: [Float]) -> [Float] {
        var lo = Float.greatestFiniteMagnitude, hi = -Float.greatestFiniteMagnitude
        for v in raw { lo = min(lo, v); hi = max(hi, v) }
        if lo >= 0 && hi <= 1 { return raw }
        return raw.map { 1 / (1 + expf(-max(-80, min(80, $0)))) }
    }

    // MARK: Running

    /// One prediction. Its working objects are released before returning, so the next model to
    /// load (during the hardware check) doesn't sit on top of them.
    private func run(_ model: MLModel, _ provider: MLFeatureProvider) throws -> [Float]? {
        try autoreleasepool { try runInPool(model, provider) }
    }

    private func runInPool(_ model: MLModel, _ provider: MLFeatureProvider) throws -> [Float]? {
        let s = CutoutNetwork.side
        let result = try model.prediction(from: provider)
        guard let out = result.featureValue(for: outputName)?.multiArrayValue else { return nil }
        let shape = out.shape.map { $0.intValue }, strides = out.strides.map { $0.intValue }
        guard shape.count >= 2, shape[shape.count - 1] == s, shape[shape.count - 2] == s else { return nil }
        // GPU outputs can have padded rows, so read through the strides.
        let sy = strides[shape.count - 2], sx = strides[shape.count - 1]
        var raw = [Float](repeating: 0, count: s * s)
        switch out.dataType {
        case .float32:
            let src = out.dataPointer.assumingMemoryBound(to: Float.self)
            for y in 0..<s { for x in 0..<s { raw[y * s + x] = src[y * sy + x * sx] } }
        case .double:
            let src = out.dataPointer.assumingMemoryBound(to: Double.self)
            for y in 0..<s { for x in 0..<s { raw[y * s + x] = Float(src[y * sy + x * sx]) } }
        default:
            #if arch(arm64)
            if out.dataType == .float16 {
                let src = out.dataPointer.assumingMemoryBound(to: Float16.self)
                for y in 0..<s { for x in 0..<s { raw[y * s + x] = Float(src[y * sy + x * sx]) } }
                return raw
            }
            #endif
            let lead = [NSNumber](repeating: 0, count: shape.count - 2)
            for y in 0..<s {
                for x in 0..<s { raw[y * s + x] = out[lead + [NSNumber(value: y), NSNumber(value: x)]].floatValue }
            }
        }
        return raw
    }

    /// Raw network output for a prepared input, on fast hardware once it has passed its check.
    private func predict(_ provider: MLFeatureProvider) throws -> [Float]? {
        lock.lock()
        defer { lock.unlock() }
        let started = Date()
        defer {
            lastSeconds = Date().timeIntervalSince(started)
            CutoutNetwork.lastPass = (lastSeconds, lastRunAccelerated)
        }
        runCount += 1
        if accelerate, let fast = CutoutNetwork.fastCandidate {
            let checking = CutoutNetwork.trust(fast.name) == nil
            // Marked as failed until it passes: if iOS closes the app during the check, this
            // hardware is not tried again on the next launch.
            if checking {
                CutoutNetwork.setTrust(fast.name, false)
                Diagnostics.note("loading the fast copy (\(fast.name)) for its check")
            }
            let out = try? run(try loaded(fast.units), provider)
            if checking {
                // First photo on this iOS version: check against the CPU. `loaded` unloads the
                // fast copy before the CPU copy loads, so only one is ever in memory.
                Diagnostics.note("fast hardware check (\(fast.name))")
                guard let reference = try run(try loaded(.cpuOnly), provider) else { return nil }
                let ok = out.map { CutoutNetwork.agree($0, reference) } ?? false
                CutoutNetwork.setTrust(fast.name, ok)
                let m = out.map { CutoutNetwork.agreement($0, reference) }
                let detail = m.map { String(format: "outline overlap %.4f, mean difference %.4f", $0.iou, $0.diff) } ?? "no output"
                Diagnostics.note("fast hardware \(fast.name) " + (ok ? "agrees" : "disagrees") + " with the CPU (" + detail + ")")
                lastRunAccelerated = false
                return reference
            }
            if let f = out, CutoutNetwork.sane(f) {
                lastRunAccelerated = true
                return f
            }
            CutoutNetwork.setTrust(fast.name, false)
        }
        lastRunAccelerated = false
        return try run(try loaded(.cpuOnly), provider)
    }

    // MARK: Exposure

    /// A tone curve for dark or flat photos, so the network sees the item clearly: the darkest
    /// and brightest 1% are stretched to the full range and dark photos are brightened
    /// (mid-tones only, never darkened). Well-exposed photos are left exactly as they are.
    /// The same curve is used for all three channels, so colours keep their hue.
    static func exposureCurve(_ rgba: [UInt8]) -> [UInt8]? {
        var hist = [Int](repeating: 0, count: 256)
        var i = 0, n = 0
        while i < rgba.count {
            let y = (54 * Int(rgba[i]) + 183 * Int(rgba[i + 1]) + 19 * Int(rgba[i + 2])) >> 8
            hist[min(255, y)] += 1
            i += 4 * 3   // every third pixel is plenty
            n += 1
        }
        guard n > 0 else { return nil }
        func percentile(_ q: Double) -> Int {
            let target = Int(Double(n) * q)
            var acc = 0
            for v in 0..<256 { acc += hist[v]; if acc > target { return v } }
            return 255
        }
        let p1 = percentile(0.01), p50 = percentile(0.5), p99 = percentile(0.99)
        let dark = p50 < 70, flat = p99 - p1 < 80
        guard dark || flat else { return nil }
        let lo = Double(p1), span = Double(max(24, p99 - p1))
        let mid = min(0.95, max(0.05, (Double(p50) - lo) / span))
        // Gamma that lifts the median towards 0.42; at most a strong lift, never a darkening.
        let gamma = dark ? min(1, max(0.45, log(0.42) / log(mid))) : 1
        var lut = [UInt8](repeating: 0, count: 256)
        for v in 0..<256 {
            let t = min(1, max(0, (Double(v) - lo) / span))
            lut[v] = UInt8(min(255, max(0, (pow(t, gamma) * 255).rounded())))
        }
        return lut
    }

    /// Foreground probability (0...1) for an image, at the image's own size.
    public func probability(of image: CGImage) throws -> Plane? {
        let s = CutoutNetwork.side
        guard var rgba = RGBAImage(cgImage: image, width: s, height: s) else { return nil }
        if let lut = CutoutNetwork.exposureCurve(rgba.pixels) {
            rgba.pixels.withUnsafeMutableBufferPointer { px in
                var i = 0
                while i < px.count { px[i] = lut[Int(px[i])]; px[i + 1] = lut[Int(px[i + 1])]; px[i + 2] = lut[Int(px[i + 2])]; i += 4 }
            }
            lastExposureCorrected = true
        } else {
            lastExposureCorrected = false
        }
        let input = try MLMultiArray(shape: [1, 3, NSNumber(value: s), NSNumber(value: s)], dataType: .float32)
        let mean: [Float] = [0.485, 0.456, 0.406], std: [Float] = [0.229, 0.224, 0.225]
        let plane = s * s
        let dst = input.dataPointer.assumingMemoryBound(to: Float.self)
        rgba.pixels.withUnsafeBufferPointer { px in
            for i in 0..<plane {
                for c in 0..<3 {
                    dst[c * plane + i] = (Float(px[i * 4 + c]) / 255 - mean[c]) / std[c]
                }
            }
        }
        let provider = try MLDictionaryFeatureProvider(dictionary: [inputName: MLFeatureValue(multiArray: input)])
        guard let raw = try predict(provider), raw.count == plane else { return nil }
        var lo = Float.greatestFiniteMagnitude, hi = -Float.greatestFiniteMagnitude, sum: Float = 0
        for v in raw { lo = min(lo, v); hi = max(hi, v); sum += v }
        lastOutputRange = (lo, hi, sum / Float(plane))
        let p = Plane(width: s, height: s, data: CutoutNetwork.probabilities(raw))
        return p.resized(width: image.width, height: image.height)
    }
}
