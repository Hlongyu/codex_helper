// Regenerate with: swift scripts/generate-tray-icons.swift
// The app's C-shaped mark, center block, and split arrow are redrawn for small tray sizes.
// macOS contains only black and transparency; AppKit supplies the tint.
import AppKit

let destination = URL(fileURLWithPath: "src-tauri/icons/tray", isDirectory: true)
try FileManager.default.createDirectory(at: destination, withIntermediateDirectories: true)

func path(_ draw: (CGMutablePath) -> Void) -> CGPath {
    let result = CGMutablePath()
    draw(result)
    return result
}

let outline = path { p in
    p.move(to: CGPoint(x: 340, y: 93))
    p.addCurve(to: CGPoint(x: 97, y: 113), control1: CGPoint(x: 265, y: 39), control2: CGPoint(x: 167, y: 52))
    p.addCurve(to: CGPoint(x: 51, y: 343), control1: CGPoint(x: 31, y: 171), control2: CGPoint(x: 15, y: 264))
    p.addCurve(to: CGPoint(x: 257, y: 449), control1: CGPoint(x: 87, y: 421), control2: CGPoint(x: 172, y: 468))
    p.addCurve(to: CGPoint(x: 341, y: 414), control1: CGPoint(x: 289, y: 442), control2: CGPoint(x: 317, y: 431))
    p.addCurve(to: CGPoint(x: 344, y: 366), control1: CGPoint(x: 359, y: 402), control2: CGPoint(x: 361, y: 380))
    p.addLine(to: CGPoint(x: 310, y: 344))
    p.addCurve(to: CGPoint(x: 290, y: 346), control1: CGPoint(x: 303, y: 339), control2: CGPoint(x: 296, y: 341))
    p.addCurve(to: CGPoint(x: 151, y: 343), control1: CGPoint(x: 249, y: 378), control2: CGPoint(x: 192, y: 377))
    p.addCurve(to: CGPoint(x: 118, y: 211), control1: CGPoint(x: 112, y: 311), control2: CGPoint(x: 99, y: 255))
    p.addCurve(to: CGPoint(x: 226, y: 142), control1: CGPoint(x: 138, y: 165), control2: CGPoint(x: 180, y: 139))
    p.addCurve(to: CGPoint(x: 291, y: 166), control1: CGPoint(x: 250, y: 143), control2: CGPoint(x: 270, y: 151))
    p.addCurve(to: CGPoint(x: 313, y: 167), control1: CGPoint(x: 299, y: 172), control2: CGPoint(x: 306, y: 172))
    p.addLine(to: CGPoint(x: 345, y: 146))
    p.addCurve(to: CGPoint(x: 340, y: 93), control1: CGPoint(x: 363, y: 134), control2: CGPoint(x: 362, y: 109))
    p.closeSubpath()
}
let center = CGPath(roundedRect: CGRect(x: 169, y: 202, width: 117, height: 109), cornerWidth: 26, cornerHeight: 26, transform: nil)
// A wider transparent split keeps both halves legible at 18pt in a monochrome template.
let upper = path { p in
    p.move(to: CGPoint(x: 327, y: 177))
    p.addLine(to: CGPoint(x: 368, y: 153))
    p.addQuadCurve(to: CGPoint(x: 395, y: 157), control: CGPoint(x: 382, y: 145))
    p.addLine(to: CGPoint(x: 482, y: 240))
    p.addQuadCurve(to: CGPoint(x: 478, y: 251), control: CGPoint(x: 492, y: 251))
    p.addLine(to: CGPoint(x: 380, y: 251))
    p.addQuadCurve(to: CGPoint(x: 369, y: 246), control: CGPoint(x: 374, y: 251))
    p.addLine(to: CGPoint(x: 323, y: 202))
    p.addQuadCurve(to: CGPoint(x: 327, y: 177), control: CGPoint(x: 313, y: 190))
    p.closeSubpath()
}
let lower = path { p in
    p.move(to: CGPoint(x: 380, y: 270))
    p.addLine(to: CGPoint(x: 478, y: 270))
    p.addQuadCurve(to: CGPoint(x: 482, y: 281), control: CGPoint(x: 492, y: 270))
    p.addLine(to: CGPoint(x: 395, y: 352))
    p.addQuadCurve(to: CGPoint(x: 368, y: 356), control: CGPoint(x: 382, y: 364))
    p.addLine(to: CGPoint(x: 327, y: 332))
    p.addQuadCurve(to: CGPoint(x: 323, y: 307), control: CGPoint(x: 313, y: 319))
    p.addLine(to: CGPoint(x: 369, y: 275))
    p.addQuadCurve(to: CGPoint(x: 380, y: 270), control: CGPoint(x: 374, y: 270))
    p.closeSubpath()
}
let shapes: [(CGPath, String)] = [(outline, "303e51"), (center, "80b9a8"), (upper, "86ccb7"), (lower, "a398d2")]

func svgPath(_ path: CGPath) -> String {
    var commands = [String]()
    func point(_ p: CGPoint) -> String { "\(p.x) \(p.y)" }
    path.applyWithBlock { element in
        let e = element.pointee
        switch e.type {
        case .moveToPoint: commands.append("M" + point(e.points[0]))
        case .addLineToPoint: commands.append("L" + point(e.points[0]))
        case .addQuadCurveToPoint: commands.append("Q" + point(e.points[0]) + " " + point(e.points[1]))
        case .addCurveToPoint: commands.append("C" + point(e.points[0]) + " " + point(e.points[1]) + " " + point(e.points[2]))
        case .closeSubpath: commands.append("Z")
        @unknown default: fatalError("Unsupported path element")
        }
    }
    return commands.joined(separator: " ")
}
let template = "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"18\" height=\"18\" viewBox=\"0 0 512 512\">\n" + shapes.map { "  <path d=\"\(svgPath($0.0))\" fill=\"#000\"/>" }.joined(separator: "\n") + "\n</svg>\n"
try template.write(to: destination.appendingPathComponent("template.svg"), atomically: true, encoding: .utf8)

func color(_ hex: String) -> CGColor {
    let value = Int(hex, radix: 16)!
    return CGColor(red: CGFloat((value >> 16) & 255) / 255, green: CGFloat((value >> 8) & 255) / 255, blue: CGFloat(value & 255) / 255, alpha: 1)
}
for (name, pixels, colored) in [("template", 18, false), ("template@2x", 36, false), ("color", 32, true), ("color@2x", 64, true)] {
    var buffer = [UInt8](repeating: 0, count: pixels * pixels * 4)
    let image = buffer.withUnsafeMutableBytes { bytes -> CGImage in
        let context = CGContext(data: bytes.baseAddress, width: pixels, height: pixels,
            bitsPerComponent: 8, bytesPerRow: pixels * 4, space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
        context.setShouldAntialias(true)
        context.translateBy(x: 0, y: CGFloat(pixels))
        let scale = CGFloat(pixels) / 512
        context.scaleBy(x: scale, y: -scale)
        if colored {
            // Like the app's sidebar icon, a light backing keeps the navy mark visible on dark taskbars.
            context.setFillColor(CGColor(gray: 1, alpha: 1))
            context.addPath(CGPath(roundedRect: CGRect(x: 0, y: 0, width: 512, height: 512), cornerWidth: 112, cornerHeight: 112, transform: nil))
            context.fillPath()
        }
        for (shape, hex) in shapes {
            context.setFillColor(colored ? color(hex) : CGColor(gray: 0, alpha: 1))
            context.addPath(shape)
            context.fillPath()
        }
        return context.makeImage()!
    }
    let bitmap = NSBitmapImageRep(cgImage: image)
    try bitmap.representation(using: .png, properties: [:])!.write(to: destination.appendingPathComponent(name + ".png"))
    if pixels == 36 || pixels == 64 {
        for offset in stride(from: 0, to: buffer.count, by: 4) {
            let alpha = Int(buffer[offset + 3])
            if alpha > 0 && alpha < 255 {
                for channel in 0..<3 { buffer[offset + channel] = UInt8(min(255, Int(buffer[offset + channel]) * 255 / alpha)) }
            }
        }
        try Data(buffer).write(to: destination.appendingPathComponent(name + ".rgba"))
    }
    print("Generated \(name) · \(pixels)×\(pixels)")
}
