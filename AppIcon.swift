// Render the Finder icon at each density. The menu bar uses a separate
// monochrome template that follows the system appearance.
import AppKit

let directory = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)

func drawIcon(_ pixels: Int) throws -> Data {
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: pixels, pixelsHigh: pixels,
        bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 32)!
    let graphics = NSGraphicsContext(bitmapImageRep: rep)!
    NSGraphicsContext.saveGraphicsState()
    defer { NSGraphicsContext.restoreGraphicsState() }
    NSGraphicsContext.current = graphics
    let scale = CGFloat(pixels) / 1024
    graphics.cgContext.scaleBy(x: scale, y: scale)
    func color(_ rgb: Int, alpha: CGFloat = 1) -> NSColor {
        NSColor(srgbRed: CGFloat(rgb >> 16) / 255, green: CGFloat((rgb >> 8) & 255) / 255,
                blue: CGFloat(rgb & 255) / 255, alpha: alpha)
    }
    func shape(_ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ radius: CGFloat) -> NSBezierPath {
        NSBezierPath(roundedRect: NSRect(x: x, y: y, width: w, height: h), xRadius: radius, yRadius: radius)
    }
    func squircle(_ rect: NSRect) -> NSBezierPath {
        let x0 = rect.minX, y0 = rect.minY, x1 = rect.maxX, y1 = rect.maxY
        let k = rect.width * 0.305, c = rect.width * 0.068
        let path = NSBezierPath()
        path.move(to: NSPoint(x: x0 + k, y: y1))
        path.line(to: NSPoint(x: x1 - k, y: y1))
        path.curve(to: NSPoint(x: x1, y: y1 - k),
                   controlPoint1: NSPoint(x: x1 - c, y: y1), controlPoint2: NSPoint(x: x1, y: y1 - c))
        path.line(to: NSPoint(x: x1, y: y0 + k))
        path.curve(to: NSPoint(x: x1 - k, y: y0),
                   controlPoint1: NSPoint(x: x1, y: y0 + c), controlPoint2: NSPoint(x: x1 - c, y: y0))
        path.line(to: NSPoint(x: x0 + k, y: y0))
        path.curve(to: NSPoint(x: x0, y: y0 + k),
                   controlPoint1: NSPoint(x: x0 + c, y: y0), controlPoint2: NSPoint(x: x0, y: y0 + c))
        path.line(to: NSPoint(x: x0, y: y1 - k))
        path.curve(to: NSPoint(x: x0 + k, y: y1),
                   controlPoint1: NSPoint(x: x0, y: y1 - c), controlPoint2: NSPoint(x: x0 + c, y: y1))
        path.close()
        return path
    }

    let tile = squircle(NSRect(x: 100, y: 100, width: 824, height: 824))
    NSGraphicsContext.saveGraphicsState()
    let tileShadow = NSShadow()
    tileShadow.shadowColor = NSColor.black.withAlphaComponent(0.18)
    tileShadow.shadowOffset = NSSize(width: 0, height: -12 * scale)
    tileShadow.shadowBlurRadius = 22 * scale
    tileShadow.set()
    NSColor.white.setFill()
    tile.fill()
    NSGraphicsContext.restoreGraphicsState()
    NSGradient(colors: [color(0xFFFFFF), color(0xFAFAFC), color(0xF1F1F5)])!
        .draw(in: tile, angle: -90)
    NSGraphicsContext.saveGraphicsState()
    tile.addClip()
    color(0xFFFFFF, alpha: 0.92).setStroke()
    tile.lineWidth = 8
    tile.stroke()
    NSGraphicsContext.restoreGraphicsState()
    color(0x000000, alpha: 0.08).setStroke()
    tile.lineWidth = 3.5
    tile.stroke()

    let monitorScale: CGFloat = 0.76
    graphics.cgContext.translateBy(x: 512, y: 512)
    graphics.cgContext.scaleBy(x: monitorScale, y: monitorScale)
    graphics.cgContext.translateBy(x: -512, y: -507)

    let bezel = shape(201, 368, 622, 394, 62)
    let stand = NSBezierPath()
    stand.move(to: NSPoint(x: 468, y: 382))
    stand.line(to: NSPoint(x: 556, y: 382))
    stand.line(to: NSPoint(x: 570, y: 274))
    stand.line(to: NSPoint(x: 454, y: 274))
    stand.close()
    let foot = shape(366, 252, 292, 38, 19)

    let shadow = NSShadow()
    shadow.shadowColor = color(0x3B1385, alpha: 0.26)
    shadow.shadowOffset = NSSize(width: 0, height: -16 * scale * monitorScale)
    shadow.shadowBlurRadius = 24 * scale * monitorScale

    NSGraphicsContext.saveGraphicsState()
    shadow.set()
    NSGradient(colors: [color(0x521EC2), color(0x7B3CF0), color(0x6125D6)])!.draw(in: stand, angle: -90)
    NSGradient(colors: [color(0x9A66FF), color(0x6A2CE0)])!.draw(in: foot, angle: -90)
    NSGraphicsContext.restoreGraphicsState()

    NSGraphicsContext.saveGraphicsState()
    foot.addClip()
    color(0xFFFFFF, alpha: 0.28).setStroke()
    foot.lineWidth = 4
    foot.stroke()
    NSGraphicsContext.restoreGraphicsState()

    NSGraphicsContext.saveGraphicsState()
    stand.addClip()
    NSGradient(starting: color(0x23085C, alpha: 0.45), ending: color(0x23085C, alpha: 0))!
        .draw(in: NSRect(x: 450, y: 330, width: 124, height: 42), angle: -90)
    NSGraphicsContext.restoreGraphicsState()

    NSGraphicsContext.saveGraphicsState()
    shadow.set()
    NSGradient(colors: [color(0x9F6EFF), color(0x7B3CF0), color(0x5820C8)])!.draw(in: bezel, angle: -90)
    NSGraphicsContext.restoreGraphicsState()

    NSGraphicsContext.saveGraphicsState()
    bezel.addClip()
    color(0xFFFFFF, alpha: 0.28).setStroke()
    bezel.lineWidth = 6
    bezel.stroke()
    NSGraphicsContext.restoreGraphicsState()

    let glass = shape(235, 402, 554, 326, 32)
    NSGradient(colors: [color(0x1D094B), color(0x491AB5), color(0x8844FA)])!
        .draw(in: glass, angle: -30)
    NSGraphicsContext.saveGraphicsState()
    glass.addClip()
    let wave = NSBezierPath()
    wave.move(to: NSPoint(x: 220, y: 390))
    wave.curve(to: NSPoint(x: 805, y: 678), controlPoint1: NSPoint(x: 520, y: 712),
               controlPoint2: NSPoint(x: 610, y: 428))
    wave.line(to: NSPoint(x: 805, y: 390))
    wave.close()
    NSGradient(starting: color(0x7C3AED), ending: color(0xD8B4FE))!.draw(in: wave, angle: 28)
    let highlight = NSBezierPath()
    highlight.move(to: NSPoint(x: 340, y: 390))
    highlight.curve(to: NSPoint(x: 805, y: 585), controlPoint1: NSPoint(x: 540, y: 582),
                    controlPoint2: NSPoint(x: 660, y: 410))
    highlight.line(to: NSPoint(x: 805, y: 390))
    highlight.close()
    NSGradient(starting: color(0xB980FA, alpha: 0.42), ending: color(0xEDE9FE, alpha: 0.58))!
        .draw(in: highlight, angle: 35)
    NSGradient(starting: color(0xFFFFFF, alpha: 0.14), ending: color(0xFFFFFF, alpha: 0))!
        .draw(in: NSRect(x: 235, y: 642, width: 554, height: 86), angle: -90)
    NSGraphicsContext.restoreGraphicsState()
    color(0x16073B, alpha: 0.32).setStroke()
    glass.lineWidth = 4
    glass.stroke()

    let dock = shape(270, 444, 58, 242, 29)
    NSGraphicsContext.saveGraphicsState()
    let dockShadow = NSShadow()
    dockShadow.shadowColor = color(0x1A0647, alpha: 0.32)
    dockShadow.shadowOffset = NSSize(width: 2 * scale * monitorScale, height: -4 * scale * monitorScale)
    dockShadow.shadowBlurRadius = 10 * scale * monitorScale
    dockShadow.set()
    color(0xFFFFFF, alpha: 0.95).setFill()
    dock.fill()
    NSGraphicsContext.restoreGraphicsState()
    if pixels >= 64 {
        let tints = [color(0x6D28D9), color(0x8B5CF6), color(0xA855F7)]
        for (index, y) in [479, 548, 617].enumerated() {
            tints[index].setFill()
            shape(282, CGFloat(y), 34, 34, 10).fill()
        }
    }
    return rep.representation(using: .png, properties: [:])!
}

for size in [16, 32, 128, 256, 512] {
    for density in 1...2 {
        let name = "icon_\(size)x\(size)\(density == 2 ? "@2x" : "").png"
        try drawIcon(size * density).write(to: directory.appendingPathComponent(name))
    }
}
