import SwiftUI

// The subdivision rules create the actual paint regions, not a texture on top
// of a single patch. One level of the construction is one step of the lesson.
enum PatternLab {
    private static let center = CGPoint(x: 160, y: 160)
    private static let turn = CGFloat.pi * 2
    private static let palettes = [
        [0x273595, 0x7266FB, 0xA7DCFF, 0xFFFFB5, 0xFF7042, 0xE83F92],
        [0x184545, 0x008B83, 0x73E2BD, 0xFAFDCC, 0xFFD52F, 0xFF7449],
        [0x5E267A, 0xB64F9F, 0xFF6583, 0xFFB343, 0xFFEAB3, 0x5AEBDF],
        [0x36266C, 0x5050CD, 0x148BF7, 0x72F6DB, 0xDBFD65, 0xFFAD99],
        [0x2A3651, 0xF95244, 0xFCB430, 0xFFF0D0, 0x8FDCC3, 0x287AD5],
        [0x40176A, 0x8E50FF, 0xFF64B2, 0xFFD5DF, 0xFE8236, 0xEBFF51]
    ]

    private typealias Builder = (Int, [Int]) -> [Part]
    private static func series(_ topic: Design.Topic, _ key: String, _ names: [String], _ steps: [String], _ build: Builder) -> [Design] {
        names.enumerated().map { index, name in
            let palette = palettes[(index + key.count) % palettes.count]
            return Design(id: "\(key)-\(index + 1)", title: name, topic: topic, paper: palette[3],
                          palette: palette, steps: steps, parts: build(index, palette), showConstruction: true)
        }
    }

    static let fractals: [Design] = [
        series(.fractals, "snowflake", ["Koch Crystal", "Ice Citadel", "Polar Compass", "Snow Crown"], [
            "Draw the shape in the middle. Make all its sides the same length.",
            "Add a small triangle to the middle of every side.",
            "Divide the new edges into thirds. Add even smaller triangles.",
            "Draw a smaller jewel in the center. Repeat the pattern inside it."
        ], crystal),
        series(.fractals, "gasket", ["Sierpinski Peak", "Duo Diamond", "Time Prism", "Kaleidoscope"], [
            "Start with the large triangles. Keep each side straight.",
            "Join the midpoints of the three sides to draw an upside-down triangle.",
            "Repeat that trick inside every corner triangle.",
            "Go one level smaller. How many triangles can you find now?"
        ], gasket),
        series(.fractals, "branch", ["River Delta", "Fan Coral", "Apple Blossom", "Sky Roots"], [
            "Start with the thick stems. Leave plenty of room around them.",
            "Split each end into smaller stems like a fork.",
            "Repeat at each new tip. Make these branches shorter.",
            "Split the ends one more time. Cap the tips with round buds."
        ], branches),
        series(.fractals, "orbit", ["Lunar Lace", "Pearl Orbit", "Bubble Hive", "Solar Cells"], [
            "Draw a big circle. Place a smaller circle right in the middle.",
            "Fit a ring of circles around the center so their sides almost touch.",
            "Repeat the ring inside each circle. Try to keep the spaces even.",
            "Give each little group a bright round center."
        ], orbit),
        series(.fractals, "carpet", ["Sierpinski Rug", "Cross Stitch", "Diamond Quilt", "Four Corners"], [
            "Outline the big square or squares. Mark each side in thirds.",
            "Connect your marks to make a smaller square in the center.",
            "Picture a grid of nine squares. Repeat the trick in the outer squares.",
            "Repeat again in the small squares. Alternate light and dark colors."
        ], carpet),
        series(.fractals, "squares", ["Square Tree", "Tower Twins", "Tilt Forest", "Electric Oak"], [
            "Draw a square trunk. Use the blue edges to check its tilt.",
            "Balance two smaller squares on top like the sides of a roof.",
            "Give each new square its own pair of smaller squares.",
            "Branch again. Look for the little triangles between the squares."
        ], squareTree),
        series(.fractals, "petals", ["Clover Field", "Pentaflake", "Honeycomb", "Daisy Chain"], [
            "Start with the shape at the center. Count its corners.",
            "Arrange matching shapes in a ring around it.",
            "Repeat the same ring in miniature inside each large shape.",
            "Add a center to each cluster. Use different colors for each level."
        ], flake)
    ].flatMap { $0 }

    static let abstract: [Design] = [
        series(.abstract, "prism", ["Disco Iris", "Nova Burst", "Solar Pinwheel", "Neon Dahlia"], [
            "Draw a small circle at the center and mark even spaces around it.",
            "Make a ring of pointed diamonds. Aim the tips outwards.",
            "Fill the gaps with shorter diamonds, turning as you go.",
            "Draw bright drops in the long diamonds and a pupil in the center."
        ], burst),
        series(.abstract, "ribbons", ["Ripple Pool", "Sound Check", "Double Swell", "Tidal Lines"], [
            "Draw the frame. Sweep the first smooth line from side to side.",
            "Stack two ribbons on top. Keep the space between them even.",
            "Repeat the rhythm of the waves across the page.",
            "Cut through the waves with round bubbles of different sizes."
        ], ribbons),
        series(.abstract, "tunnel", ["Impossible Stair", "Warp Drive", "Violet Vortex", "Time Portal"], [
            "Start with the outside shape. Count its corners.",
            "Draw smaller copies inside. Turn each copy a little.",
            "Keep turning and shrinking. Imagine looking down a deep tunnel.",
            "Follow the last shapes into the middle. Add a tiny glowing center."
        ], tunnel),
        series(.abstract, "mosaic", ["Garden Tiles", "Subway Map", "Cut Paper", "Vinyl Grid"], [
            "Split a big square into equal rows and columns.",
            "Inside the first set of tiles, draw curves or diagonals.",
            "Turn the motif to fill the other tiles. Follow the corners carefully.",
            "Add small circles at the joins. Look for shapes that cross two tiles."
        ], tiles),
        series(.abstract, "mobile", ["Balancing Act", "Swing Jazz", "Little Satellites", "Hanging Garden"], [
            "Draw a thin frame. Make the lines lean to balance the shapes.",
            "Hang a shape at the end of each arm.",
            "Draw a smaller shape inside each one, like a paper cutout.",
            "Add circles at the joints. Try a new color on every arm."
        ], mobile),
        series(.abstract, "mask", ["Split Portrait", "Moon Mask", "Picnic Face", "Neon Muse"], [
            "Sketch the outside of the face. Follow the big curves or corners.",
            "Draw one line down the middle. Bend it out to make a nose.",
            "Try two different shapes for the eyes. Add round pupils.",
            "Finish with a graphic mouth and bold patterns on the cheeks."
        ], mask)
    ].flatMap { $0 }

    private static func polar(_ p: CGPoint, _ r: CGFloat, _ angle: CGFloat) -> CGPoint {
        CGPoint(x: p.x + r * cos(angle), y: p.y + r * sin(angle))
    }

    private static func mix(_ a: CGPoint, _ b: CGPoint, _ t: CGFloat) -> CGPoint {
        CGPoint(x: a.x + (b.x - a.x) * t, y: a.y + (b.y - a.y) * t)
    }

    private static func vertices(_ c: CGPoint, _ r: CGFloat, _ count: Int, _ angle: CGFloat = -.pi / 2) -> [CGPoint] {
        (0..<count).map { polar(c, r, angle + turn * CGFloat($0) / CGFloat(count)) }
    }

    private static func shape(_ step: Int, _ color: Int, _ points: [CGPoint], _ width: CGFloat = 2.5) -> Part {
        var path = Path()
        path.addLines(points)
        path.closeSubpath()
        return Part(step: step, path: path, kind: .patch, color: color, weight: width)
    }

    private static func disk(_ step: Int, _ color: Int, _ p: CGPoint, _ radius: CGFloat, _ weight: CGFloat = 2.5) -> Part {
        oval(step, color, p.x, p.y, radius, radius, weight)
    }

    private static func crystal(_ variant: Int, _ colors: [Int]) -> [Part] {
        let count = variant + 3
        let radius: CGFloat = [144, 130, 118, 120][variant]
        let corners = vertices(center, radius, count)
        var result = [shape(1, colors[2], corners, 3)]
        func edge(_ a: CGPoint, _ b: CGPoint, _ level: Int) {
            let u = mix(a, b, 1 / 3), v = mix(a, b, 2 / 3)
            let tip = polar(u, hypot(v.y - u.y, v.x - u.x), atan2(v.y - u.y, v.x - u.x) - .pi / 3)
            result.append(shape(level, colors[level == 2 ? 1 : 4], [u, tip, v], 2))
            if level < 3 {
                edge(a, u, 3); edge(u, tip, 3); edge(tip, v, 3); edge(v, b, 3)
            }
        }
        for i in corners.indices { edge(corners[i], corners[(i + 1) % count], 2) }
        for i in 0..<3 {
            result.append(shape(4, colors[[5, 0, 3][i]], vertices(center, 57 - 17 * CGFloat(i), count, .pi / 2 + CGFloat(i) * 0.18)))
        }
        return result
    }

    private static func gasket(_ variant: Int, _ colors: [Int]) -> [Part] {
        var result: [Part] = []
        func divide(_ a: CGPoint, _ b: CGPoint, _ c: CGPoint, _ step: Int) {
            let ab = mix(a, b, 0.5), bc = mix(b, c, 0.5), ca = mix(c, a, 0.5)
            result.append(shape(step, colors[step], [ab, bc, ca], 1.7))
            if step < 4 {
                divide(a, ab, ca, step + 1); divide(b, bc, ab, step + 1); divide(c, ca, bc, step + 1)
            }
        }
        func triangle(_ a: CGPoint, _ b: CGPoint, _ c: CGPoint) {
            result.append(shape(1, colors[1], [a, b, c], 3))
            divide(a, b, c, 2)
        }
        let north = CGPoint(x: 160, y: 15), south = CGPoint(x: 160, y: 305)
        switch variant {
        case 0: triangle(north, CGPoint(x: 10, y: 284), CGPoint(x: 310, y: 284))
        case 1:
            for tip in [north, south] { triangle(tip, CGPoint(x: 42, y: 160), CGPoint(x: 278, y: 160)) }
        case 2:
            for y in [CGFloat(24), 296] { triangle(center, CGPoint(x: 29, y: y), CGPoint(x: 291, y: y)) }
        default:
            let corners = vertices(center, 145, 6)
            for i in 0..<6 { triangle(center, corners[i], corners[(i + 1) % 6]) }
        }
        return result
    }

    private static func branches(_ variant: Int, _ colors: [Int]) -> [Part] {
        let forks = variant == 1 ? 3 : 2
        let spread: CGFloat = [0.55, 0.83, 0.38, 0.56][variant]
        var result: [Part] = []
        func draw(_ base: CGPoint, _ angle: CGFloat, _ length: CGFloat, _ level: Int) {
            let top = polar(base, length, angle)
            let width = length * 0.135
            let l = angle - .pi / 2, r = angle + .pi / 2
            result.append(shape(level, colors[level - 1], [polar(base, width, l), polar(top, width * 0.68, l),
                                                         polar(top, width * 0.68, r), polar(base, width, r)], 1.8))
            if level == 4 {
                result.append(disk(4, colors[5], top, length * 0.28, 1.8))
            } else {
                for i in 0..<forks {
                    let bend = CGFloat(2 * i - forks + 1) * spread
                    draw(top, angle + bend, length * 0.71, level + 1)
                }
            }
        }
        if variant < 2 { draw(CGPoint(x: 160, y: 298), -.pi / 2, 100, 1) }
        else {
            let stems = variant == 2 ? 5 : 2
            for i in 0..<stems { draw(center, turn * CGFloat(i) / CGFloat(stems) - .pi / 2, 54, 1) }
        }
        return result
    }

    private static func orbit(_ variant: Int, _ colors: [Int]) -> [Part] {
        let count = [4, 5, 6, 8][variant]
        let outer: CGFloat = 145
        let ratio = sin(.pi / CGFloat(count))
        let r = outer * ratio / (1 + ratio)
        let inner = outer - 2 * r
        var result = [disk(1, colors[0], center, outer, 3), disk(1, colors[3], center, inner)]
        let satellites = vertices(center, outer - r, count)
        for (i, c) in satellites.enumerated() {
            result.append(disk(2, colors[i % 2 + 1], c, r))
            for bead in vertices(c, r * 0.67, 6 - variant % 2) {
                result.append(disk(3, colors[(i + 4) % 6], bead, r * 0.29, 1.8))
            }
            result.append(disk(4, colors[3], c, r * 0.32))
        }
        result.append(shape(4, colors[5], vertices(center, inner * 0.82, count)))
        return result
    }

    private static func carpet(_ variant: Int, _ colors: [Int]) -> [Part] {
        var result: [Part] = []
        let rotation: CGFloat = variant == 2 ? .pi / 4 : 0
        func tile(_ c: CGPoint, _ side: CGFloat, _ step: Int) {
            let points = vertices(c, side / sqrt(2), 4, rotation + .pi / 4)
            result.append(shape(step, colors[step], points, max(1.7, min(3, side / 7))))
        }
        func split(_ c: CGPoint, _ edge: CGFloat, _ step: Int) {
            let side = edge / 3
            tile(c, side, step)
            guard step < 4 else { return }
            for i in 0..<8 where variant == 0 || (i % 2 == variant % 2) {
                let offset = i % 2 == 0 ? side : side * sqrt(2)
                split(polar(c, offset, rotation + CGFloat(i) * .pi / 4), side, step + 1)
            }
        }
        let roots = variant == 3 ? vertices(center, 100, 4, .pi / 4) : [center]
        for c in roots {
            let side: CGFloat = [276, 270, 205, 132][variant]
            tile(c, side, 1); split(c, side, 2)
        }
        return result
    }

    private static func squareTree(_ variant: Int, _ colors: [Int]) -> [Part] {
        var result: [Part] = []
        let tilt: CGFloat = [0.25, 0.25, 0.17, 0.32][variant] * .pi
        func square(_ base: CGPoint, _ direction: CGFloat, _ size: CGFloat, _ step: Int) {
            let top = polar(base, size, direction)
            let left = direction - .pi / 2, right = direction + .pi / 2
            let a = polar(top, size / 2, left), b = polar(top, size / 2, right)
            result.append(shape(step, colors[step], [polar(base, size / 2, left), a, b, polar(base, size / 2, right)]))
            if step < 4 {
                let tip = polar(a, size * cos(tilt), right - tilt)
                square(mix(a, tip, 0.5), direction - tilt, size * cos(tilt), step + 1)
                square(mix(b, tip, 0.5), right - tilt, size * sin(tilt), step + 1)
            }
        }
        switch variant {
        case 1:
            for angle in [-CGFloat.pi / 2, .pi / 2] { square(center, angle, 48, 1) }
        case 2:
            for x in [CGFloat(87), 211] { square(CGPoint(x: x, y: 242), -1.42, 42, 1) }
        default: square(CGPoint(x: variant == 3 ? 136 : 160, y: 269), -.pi / 2, 62, 1)
        }
        return result
    }

    private static func flake(_ variant: Int, _ colors: [Int]) -> [Part] {
        let count = [4, 5, 6, 8][variant]
        let radius: CGFloat = [49, 48, 46, 37][variant]
        let stride = radius * (variant == 3 ? 2.68 : 2)
        var result: [Part] = []
        for (i, c) in ([center] + vertices(center, stride, count)).enumerated() {
            result.append(shape(i == 0 ? 1 : 2, colors[i % 3], vertices(c, radius, count)))
            let small = radius * (variant == 3 ? 0.24 : 0.3)
            for little in vertices(c, radius * 0.61, count) {
                result.append(shape(3, colors[4], vertices(little, small, count), 1.5))
            }
            result.append(shape(4, colors[5], vertices(c, small, count), 1.8))
        }
        return result
    }

    private static func burst(_ variant: Int, _ colors: [Int]) -> [Part] {
        let count = [6, 9, 8, 12][variant]
        let slice = turn / CGFloat(count)
        var result = [disk(1, colors[3], center, 39)]
        for i in 0..<count {
            let start = CGFloat(i) * slice
            let bend = variant == 2 ? slice * 0.62 : 0
            for layer in 0..<2 {
                let a = start + CGFloat(layer) * slice / 2
                let end: CGFloat = layer == 0 ? 145 : [95, 55, 109, 120][variant]
                let m = end * 0.64
                let points = [polar(center, 39, a), polar(center, m, a - slice / 4),
                              polar(center, end, a + bend), polar(center, m, a + slice / 4)]
                result.append(shape(layer + 2, colors[(i + 3 * layer) % 6], points, 2))
            }
            result.append(disk(4, colors[3], polar(center, 90, start), min(10, slice * 15), 2))
        }
        result.append(disk(4, colors[0], center, 21))
        return result
    }

    private static func ribbons(_ variant: Int, _ colors: [Int]) -> [Part] {
        let count = [5, 9, 7, 11][variant]
        let loops: CGFloat = [1, 3, 2, 1.5][variant]
        func y(_ row: Int, _ x: CGFloat) -> CGFloat {
            let t = CGFloat(row) / CGFloat(count)
            let wave = sin(loops * turn * (x - 26) / 268 + CGFloat(variant))
            return 25 + t * 270 + wave * sin(t * .pi) * 55
        }
        var result: [Part] = []
        let edge = (0...60).map { 26 + CGFloat($0) * 268 / 60 }
        for i in 0..<count {
            let upper = edge.map { CGPoint(x: $0, y: y(i, $0)) }
            let lower = edge.reversed().map { CGPoint(x: $0, y: y(i + 1, $0)) }
            result.append(shape(i == 0 ? 1 : (i < 3 ? 2 : 3), colors[i % 6], upper + lower, 2))
        }
        for i in 0..<(3 + variant) {
            let x = 70 + CGFloat(i * 180) / CGFloat(2 + variant)
            result.append(disk(4, colors[(i + 4) % 6], CGPoint(x: x, y: 80 + (i.isMultiple(of: 2) ? x : 275 - x) / 2), 34 - CGFloat(i) * 4))
        }
        return result
    }

    private static func tunnel(_ variant: Int, _ colors: [Int]) -> [Part] {
        let sides = [3, 4, 6, 8][variant]
        let scale: CGFloat = [0.72, 0.8, 0.84, 0.86][variant]
        let angle: CGFloat = [0.19, -0.18, 0.32, 0.15][variant]
        var result: [Part] = []
        var radius: CGFloat = 147
        let rings = 8 + variant * 2
        for i in 0..<rings {
            let points = vertices(center, radius, sides, -.pi / 2 + angle * CGFloat(i))
            let step = i == 0 ? 1 : 2 + (i - 1) * 3 / (rings - 1)
            result.append(shape(step, colors[i % 6], points, 2))
            radius *= scale
        }
        result.append(disk(4, colors[3], center, radius / 2, 1.8))
        return result
    }

    private static func tiles(_ variant: Int, _ colors: [Int]) -> [Part] {
        let n = 3 + variant
        let side = 270 / CGFloat(n)
        var result: [Part] = []
        for row in 0..<n {
            for col in 0..<n {
                let c = CGPoint(x: 25 + side * (CGFloat(col) + 0.5), y: 25 + side * (CGFloat(row) + 0.5))
                let spin = (row * row + 3 * col + row * col) % 4
                let square = vertices(c, side / sqrt(2), 4, .pi / 4 + .pi / 2 * CGFloat(spin))
                result.append(shape(1, colors[(row + col) % 3], square, 2))
                let step = (row + col) % 2 + 2
                if variant == 2 {
                    result.append(shape(step, colors[3 + spin % 3], Array(square.prefix(3)), 2))
                } else {
                    var path = Path()
                    path.move(to: square[0]); path.addLine(to: square[1])
                    path.addQuadCurve(to: square[3], control: variant == 1 ? c : square[2])
                    path.closeSubpath()
                    result.append(Part(step: step, path: path, kind: .patch, color: colors[3 + spin % 3], weight: 2))
                }
                if row + 1 < n && col + 1 < n {
                    let join = CGPoint(x: c.x + side / 2, y: c.y + side / 2)
                    result.append(disk(4, colors[4 - spin], join, side * 0.17, 2))
                }
            }
        }
        // Put all the medallions above the adjoining tiles.
        return result.filter { $0.step != 4 } + result.filter { $0.step == 4 }
    }

    private static func mobile(_ variant: Int, _ colors: [Int]) -> [Part] {
        let n = 4 + variant
        var result: [Part] = []
        for i in 0..<n {
            let y = 40 + CGFloat(i) * 220 / CGFloat(n - 1)
            let sign: CGFloat = i.isMultiple(of: 2) ? -1 : 1
            let hub = CGPoint(x: 160, y: y)
            let a = CGPoint(x: 160 + sign * (96 + CGFloat(i % 3) * 7), y: y + 14)
            let b = CGPoint(x: 160 - sign * 38, y: y - 9)
            var arm = Path()
            arm.addLines([a, b]); arm.move(to: hub); arm.addLine(to: CGPoint(x: 160, y: 16))
            result.append(Part(step: 1, path: arm, kind: .ink, color: outline, weight: 3))
            let sides = 3 + (i + variant) % 5
            result.append(shape(2, colors[i % 6], vertices(a, 35, sides)))
            result.append(disk(3, colors[(i + 2) % 6], a, 13))
            result.append(disk(4, colors[(i + 3) % 6], b, 13 + CGFloat(i % 2) * 5))
            result.append(disk(4, colors[1], hub, 6))
        }
        return result
    }

    private static func mask(_ variant: Int, _ colors: [Int]) -> [Part] {
        let edges = [7, 22, 6, 9][variant]
        let half = CGFloat(variant) * 0.18
        let face = vertices(center, 144, edges, .pi / 2 - half)
        let right = Array(face[(edges / 2)...]) + [face[0], CGPoint(x: 166, y: 196),
                                                   CGPoint(x: 132, y: 185), CGPoint(x: 167, y: 140)]
        let leftEye = CGPoint(x: 101, y: 127), rightEye = CGPoint(x: 211, y: 126)
        return [
            shape(1, colors[4], face, 4), shape(2, colors[1], right, 4),
            shape(3, colors[3], vertices(leftEye, 42, 3 + variant, -.pi / 2)),
            oval(3, colors[3], rightEye.x, rightEye.y, 37, 27 + CGFloat(variant * 3), 3),
            disk(3, colors[0], leftEye, 13), disk(3, colors[0], rightEye, 16),
            shape(4, colors[5], vertices(CGPoint(x: 97, y: 185), 22, edges)),
            disk(4, colors[2], CGPoint(x: 222, y: 184), 19),
            patch(4, colors[2], variant % 2 == 0 ? "M 117 222 Q 160 204 203 222 Q 157 270 117 222 Z" : "M 120 222 L 176 211 L 199 233 L 143 241 Z", 3),
            line(4, "M 132 225 L 185 225", 3)
        ]
    }
}
