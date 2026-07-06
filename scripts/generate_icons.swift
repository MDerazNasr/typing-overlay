import AppKit
import Foundation

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let assetsURL = root.appendingPathComponent("assets", isDirectory: true)
let iconsetURL = assetsURL.appendingPathComponent("AppIcon.iconset", isDirectory: true)
let icnsURL = assetsURL.appendingPathComponent("AppIcon.icns")
let pngURL = assetsURL.appendingPathComponent("AppIcon.png")

try FileManager.default.createDirectory(at: iconsetURL, withIntermediateDirectories: true)

func drawIcon(size: CGFloat) {
    NSColor(calibratedRed: 0.06, green: 0.07, blue: 0.09, alpha: 1).setFill()
    NSBezierPath(roundedRect: NSRect(x: 0, y: 0, width: size, height: size), xRadius: size * 0.22, yRadius: size * 0.22).fill()

    let plate = NSRect(x: size * 0.13, y: size * 0.28, width: size * 0.74, height: size * 0.44)
    NSColor(calibratedRed: 0.14, green: 0.17, blue: 0.22, alpha: 1).setFill()
    NSBezierPath(roundedRect: plate, xRadius: size * 0.055, yRadius: size * 0.055).fill()

    NSColor(calibratedRed: 0.93, green: 0.96, blue: 1.0, alpha: 1).setStroke()
    let outline = NSBezierPath(roundedRect: plate, xRadius: size * 0.055, yRadius: size * 0.055)
    outline.lineWidth = max(2, size * 0.012)
    outline.stroke()

    let colors: [NSColor] = [
        NSColor(calibratedRed: 0.98, green: 0.28, blue: 0.24, alpha: 1),
        NSColor(calibratedRed: 0.12, green: 0.73, blue: 0.46, alpha: 1),
        NSColor(calibratedRed: 0.16, green: 0.58, blue: 0.96, alpha: 1),
        NSColor(calibratedRed: 1.0, green: 0.78, blue: 0.22, alpha: 1)
    ]

    let keyWidth = size * 0.08
    let keyHeight = size * 0.065
    let spacing = size * 0.025
    let startX = size * 0.22
    let startY = size * 0.40

    for row in 0..<3 {
        for column in 0..<6 {
            colors[(row + column) % colors.count].setFill()
            let x = startX + CGFloat(column) * (keyWidth + spacing) + CGFloat(row) * size * 0.018
            let y = startY + CGFloat(row) * (keyHeight + spacing)
            NSBezierPath(roundedRect: NSRect(x: x, y: y, width: keyWidth, height: keyHeight), xRadius: size * 0.012, yRadius: size * 0.012).fill()
        }
    }

    NSColor(calibratedRed: 0.93, green: 0.96, blue: 1.0, alpha: 1).setFill()
    NSBezierPath(roundedRect: NSRect(x: size * 0.31, y: size * 0.32, width: size * 0.38, height: size * 0.045), xRadius: size * 0.02, yRadius: size * 0.02).fill()
}

func writePNG(pixels: Int, name: String) throws {
    guard let bitmap = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: pixels,
        pixelsHigh: pixels,
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    ) else {
        throw NSError(domain: "IconGeneration", code: 1)
    }

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
    drawIcon(size: CGFloat(pixels))
    NSGraphicsContext.restoreGraphicsState()

    guard let data = bitmap.representation(using: .png, properties: [:]) else {
        throw NSError(domain: "IconGeneration", code: 2)
    }

    let url = iconsetURL.appendingPathComponent(name)
    try data.write(to: url)
}

let outputs: [(points: Int, scale: Int, name: String)] = [
    (16, 1, "icon_16x16.png"),
    (16, 2, "icon_16x16@2x.png"),
    (32, 1, "icon_32x32.png"),
    (32, 2, "icon_32x32@2x.png"),
    (128, 1, "icon_128x128.png"),
    (128, 2, "icon_128x128@2x.png"),
    (256, 1, "icon_256x256.png"),
    (256, 2, "icon_256x256@2x.png"),
    (512, 1, "icon_512x512.png"),
    (512, 2, "icon_512x512@2x.png")
]

for output in outputs {
    let pixels = output.points * output.scale
    try writePNG(pixels: pixels, name: output.name)
}

try? FileManager.default.removeItem(at: pngURL)
try FileManager.default.copyItem(
    at: iconsetURL.appendingPathComponent("icon_512x512@2x.png"),
    to: pngURL
)

let process = Process()
process.executableURL = URL(fileURLWithPath: "/usr/bin/iconutil")
process.arguments = ["-c", "icns", iconsetURL.path, "-o", icnsURL.path]
try process.run()
process.waitUntilExit()

if process.terminationStatus != 0 {
    print("Generated \(pngURL.path)")
    exit(0)
}

print("Generated \(icnsURL.path)")
