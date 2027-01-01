import SwiftUI

enum Worlds {
    static let designs: [Design] = coast + water + highlands + country + city + fantasy + space

    // Sun, warm accent, foliage, water, deep shadow and reflected light.
    private typealias Palette = (Int, Int, Int, Int, Int, Int)
    private static let tropic: Palette = (0xFFD358, 0xFF675C, 0x39C98F, 0x32CDE3, 0x3363AF, 0xFFF2CF)
    private static let dusk: Palette = (0xFFBE49, 0xF35D75, 0x59DABF, 0x538BDB, 0x534389, 0xFFE7BD)
    private static let arctic: Palette = (0xFFCF57, 0xFE776A, 0x5DFFD5, 0x54C9F0, 0x405BB0, 0xECFEFF)
    private static let marine: Palette = (0xFFDC48, 0xFF6965, 0x6CE1A2, 0x38B1DE, 0x375197, 0xD5FFFF)
    private static let grove: Palette = (0xFFCE55, 0xE96747, 0x8DCF50, 0x44CADB, 0x27776C, 0xFFF3CB)
    private static let fjord: Palette = (0xFFCF51, 0xFA5349, 0x4AB497, 0x62B7E3, 0x405488, 0xF4FCFF)
    private static let night: Palette = (0xFFCF50, 0xFF7C7A, 0x4AC6BC, 0x647DDB, 0x413C77, 0xFFF5CE)
    private static let clay: Palette = (0xFFBC43, 0xE9613B, 0x4EB696, 0x4AADD7, 0x854366, 0xFFE2A0)
    private static let orchard: Palette = (0xFFD24B, 0xED5643, 0xA1CF48, 0x59BBDC, 0x287861, 0xFFF1CA)
    private static let blossom: Palette = (0xFFBA46, 0xFC6473, 0x8FCA81, 0x70BED7, 0x584580, 0xFFE6E2)
    private static let metro: Palette = (0xFFCC44, 0xFF6549, 0x26C3AB, 0x479DE2, 0x484578, 0xFFF3D1)
    private static let neon: Palette = (0xFFDD45, 0xFF5397, 0x4CEFD9, 0x557AF1, 0x49318C, 0xFFEAC0)
    private static let dream: Palette = (0xFFCF50, 0xFF6EAA, 0x56DBBF, 0x73C8FF, 0x8D64DA, 0xFFF3E7)
    private static let cosmos: Palette = (0xFFCB4B, 0xFF6D63, 0x4FE7B6, 0x6EA3FC, 0x5F4FB0, 0xE6F3FF)

    private static func world(_ slug: String, _ title: String, _ paper: Int, _ colors: Palette,
                              _ draw: (Poster) -> Void) -> Design {
        let p = Poster(colors)
        draw(p)
        return Design(id: "scenes-" + slug, title: title, topic: .scenes, paper: paper,
                      palette: [p.gold, p.red, p.green, p.blue, p.dark, p.light],
                      steps: p.steps, parts: p.parts, showConstruction: true)
    }

    // A lesson is painted back to front. Each instruction starts a new layer.
    private final class Poster {
        let gold, red, green, blue, dark, light: Int
        var steps: [String] = []
        var parts: [Part] = []

        init(_ colors: Palette) { (gold, red, green, blue, dark, light) = colors }

        func step(_ text: String) { steps.append(text) }
        func fill(_ color: Int, _ path: String, _ width: CGFloat = 4.5) {
            parts.append(patch(steps.count, color, path, width))
        }
        func round(_ color: Int, _ x: CGFloat, _ y: CGFloat, _ rx: CGFloat, _ ry: CGFloat? = nil, _ width: CGFloat = 4.5) {
            parts.append(oval(steps.count, color, x, y, rx, ry ?? rx, width))
        }
        func ink(_ path: String, _ width: CGFloat = 4) { parts.append(line(steps.count, path, width)) }
        func star(_ x: CGFloat, _ y: CGFloat, _ r: CGFloat) { parts.append(twinkle(steps.count, x, y, r, gold)) }

        // A motif has its own local origin. Keep the smaller copies easy to trace.
        func place(_ x: CGFloat, _ y: CGFloat, _ scale: CGFloat = 1, flip: Bool = false, _ draw: () -> Void) {
            let start = parts.count
            draw()
            let map = CGAffineTransform(translationX: x, y: y).scaledBy(x: flip ? -scale : scale, y: scale)
            for i in start..<parts.count {
                let a = parts[i]
                parts[i] = Part(step: a.step, path: a.path.applying(map), kind: a.kind,
                                color: a.color, weight: max(3, a.weight * scale), region: a.region)
            }
        }

        func cloud(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat = 1) {
            place(x, y, size) {
                fill(light, "M -34 11 C -54 8 -49 -18 -29 -14 C -22 -42 16 -41 21 -16 C 47 -22 55 11 32 11 Z")
            }
        }
        func birds(_ x: CGFloat, _ y: CGFloat) {
            place(x, y) {
                ink("M -30 0 Q -20 -6 -11 6 Q -7 -8 6 -8 M 9 14 Q 17 10 23 19 Q 26 9 35 9")
            }
        }
        func moon(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat = 1) {
            place(x, y, size) {
                fill(gold, "M 3 -36 C -52 -35 -44 47 8 34 Q 28 29 33 9 C -2 23 -20 -14 3 -36 Z")
            }
        }
        func sail(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
            place(x, y, size) {
                ink("M 0 -7 L 0 -100")
                fill(light, "M -7 -94 Q -35 -54 -48 -30 L -7 -30 Z")
                fill(gold, "M 7 -85 Q 33 -64 42 -30 L 7 -30 Z")
                fill(red, "M -56 -19 L 54 -19 L 35 0 L -32 0 Z")
            }
        }
        func palm(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat, flip: Bool = false) {
            place(x, y, size, flip: flip) {
                fill(gold, "M -12 0 Q -4 -68 -39 -114 L -28 -119 Q 11 -78 10 0 Z")
                ink("M -8 -33 L 6 -38 M -17 -67 L -4 -72", 3)
                fill(green, "M -32 -115 Q -66 -148 -97 -110 Q -65 -115 -48 -102 Q -86 -99 -81 -62 Q -57 -88 -29 -98 Q -7 -91 8 -64 Q 19 -94 -12 -107 Q 7 -117 35 -109 Q 15 -141 -19 -121 Q -9 -141 3 -150 Q -30 -152 -32 -115 Z")
                round(red, -35, -101, 9)
                round(red, -19, -96, 9)
            }
        }
        func peak(_ x: CGFloat, _ base: CGFloat, _ size: CGFloat) {
            place(x, base, size) {
                fill(blue, "M -112 0 L -10 -134 Q 0 -148 10 -134 L 109 0 Z")
                fill(dark, "M 0 -125 L 109 0 L 37 0 Z")
                fill(light, "M -50 -82 L -10 -134 Q 0 -148 10 -134 L 48 -82 L 20 -90 L 8 -70 L -12 -90 L -30 -77 Z")
            }
        }
        func pine(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ color: Int? = nil) {
            place(x, y, size) {
                ink("M 0 -4 L 0 -29", 8)
                fill(color ?? green, "M 0 -112 L -27 -63 L -15 -63 L -37 -21 Q 0 -13 37 -21 L 15 -63 L 27 -63 Z")
                ink("M -13 -47 L 0 -39 L 12 -46", 3.5)
            }
        }
        func leaf(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat, flip: Bool = false) {
            place(x, y, size, flip: flip) {
                fill(green, "M 0 0 Q -64 -13 -64 -90 Q 1 -76 0 0 Z")
                ink("M 0 0 L -45 -63 M -26 -35 L -47 -39 M -33 -46 L -31 -63")
            }
        }
        func house(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ wall: Int, _ roof: Int) {
            place(x, y, size) {
                fill(wall, "M -36 0 L -36 -65 L 0 -98 L 36 -65 L 36 0 Z")
                fill(roof, "M -46 -64 L 0 -109 L 46 -64 L 29 -64 L 0 -90 L -29 -64 Z")
                round(light, 0, -60, 10)
                fill(roof, "M -13 0 L -13 -25 Q 0 -46 13 -25 L 13 0 Z")
            }
        }
        func crystals(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
            place(x, y, size) {
                fill(blue, "M -24 -2 L -46 -63 L -23 -56 L -4 -28 L 31 -74 L 48 -66 L 25 -2 Z")
                fill(light, "M -9 0 L -21 -65 L 0 -105 L 19 -71 L 12 0 Z")
                ink("M -21 -65 L 1 -53 L 19 -71 M 1 -53 L 4 -2")
            }
        }
        func cactus(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
            place(x, y, size) {
                fill(green, "M -14 0 L -14 -40 Q -49 -41 -46 -84 Q -37 -99 -27 -84 Q -29 -63 -14 -63 L -14 -117 Q 0 -144 14 -117 L 14 -85 Q 30 -85 29 -104 Q 38 -119 47 -104 Q 50 -64 14 -62 L 14 0 Z")
                ink("M 0 -99 L 0 -27")
            }
        }
        func flower(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat) {
            place(x, y, size) {
                fill(red, "M -12 -15 C -17 -41 17 -41 12 -15 C 37 -31 45 3 20 7 C 44 26 8 43 0 20 C -14 46 -42 20 -20 7 C -47 1 -31 -30 -12 -15 Z")
                round(gold, 0, 0, 10)
            }
        }
        func balloon(_ x: CGFloat, _ y: CGFloat, _ size: CGFloat, _ color: Int) {
            place(x, y, size) {
                ink("M -16 -48 L -10 -15 M 16 -48 L 10 -15")
                fill(gold, "M -16 -21 L 16 -21 L 12 0 L -12 0 Z")
                fill(color, "M -19 -41 C -151 -209 151 -209 19 -41 Z")
                fill(light, "M -7 -41 C -70 -209 70 -209 7 -41 Z")
            }
        }
        func windows(_ x: CGFloat, _ y: CGFloat, _ columns: Int, _ rows: Int, _ color: Int? = nil) {
            for j in 0..<rows {
                for i in 0..<columns {
                    place(x + CGFloat(i * 19), y + CGFloat(j * 24)) {
                        fill(color ?? light, "M 0 0 L 11 0 L 11 15 L 0 15 Z", 3)
                    }
                }
            }
        }
    }

    // MARK: - Coasts
    private static let coast: [Design] = [
        world("parasol-bay", "Parasol Bay", 0x92E3FE, tropic) { p in
            p.step("Circle the sun and puff out two clouds.")
            p.round(p.gold, 231, 66, 42)
            p.cloud(81, 60)
            p.cloud(272, 94, 0.72)
            p.step("Draw the horizon and a two-sail boat.")
            p.fill(p.blue, "M 0 156 L 320 156 L 320 320 L 0 320 Z")
            p.sail(225, 184, 0.72)
            p.ink("M 207 195 L 241 195 M 265 209 L 298 209 M 149 175 L 169 175")
            p.step("Bend two foamy curves onto the sand.")
            p.fill(p.light, "M 0 182 Q 43 171 70 200 Q 115 189 158 222 Q 201 213 254 234 Q 286 225 320 225 L 320 320 L 0 320 Z")
            p.fill(p.gold, "M 0 203 C 83 202 146 275 320 242 L 320 320 L 0 320 Z")
            p.step("Tilt a pole and arch a striped umbrella.")
            p.ink("M 81 265 L 115 121", 8)
            p.fill(p.red, "M 13 149 C 47 53 194 82 190 190 Q 157 166 130 176 Q 106 151 71 162 Q 43 140 13 149 Z")
            p.fill(p.light, "M 71 162 Q 81 107 117 94 Q 144 114 130 176 Q 106 151 71 162 Z")
            p.step("Curve three panels around a beach ball.")
            p.round(p.red, 216, 261, 43)
            p.fill(p.green, "M 199 247 Q 236 217 256 246 Q 248 269 199 247 Z")
            p.fill(p.light, "M 199 247 Q 228 269 218 304 Q 187 299 199 247 Z")
            p.round(p.dark, 199, 247, 9)
            p.ink("M 118 277 L 135 277 M 40 242 L 51 242 M 260 296 L 278 296")
        },
        world("beacon-point", "Beacon Point", 0xAC9BEF, dusk) { p in
            p.step("Sketch a crescent and a beam of light.")
            p.moon(81, 52)
            p.star(142, 35, 18)
            p.fill(p.light, "M 225 86 L 0 99 L 0 159 L 225 105 Z")
            p.birds(58, 114)
            p.step("Roll the sea past a jagged cliff.")
            p.fill(p.blue, "M 0 171 Q 48 158 90 174 Q 140 189 189 169 L 320 169 L 320 320 L 0 320 Z")
            p.fill(p.dark, "M 97 282 L 137 220 L 153 212 L 171 184 L 278 168 L 320 175 L 320 320 L 114 320 Z")
            p.ink("M 157 253 L 183 211 M 233 201 L 217 237 M 264 274 L 299 211")
            p.step("Taper the tower and wrap it with stripes.")
            p.fill(p.light, "M 184 187 L 204 104 L 250 104 L 272 187 Z")
            p.fill(p.red, "M 199 124 L 254 117 L 259 137 L 193 148 Z")
            p.fill(p.red, "M 189 166 L 263 153 L 269 176 L 184 187 Z")
            p.step("Cap the lantern with a triangle roof.")
            p.fill(p.gold, "M 204 107 L 204 74 L 250 74 L 250 107 Z")
            p.ink("M 227 75 L 227 105 M 192 108 L 262 108 M 226 32 L 226 49", 6)
            p.fill(p.red, "M 193 74 L 226 45 L 261 74 Z")
            p.step("Curl a wave up against the rocks.")
            p.fill(p.light, "M 0 223 Q 86 264 157 264 C 194 264 167 213 141 237 C 156 185 223 213 227 258 Q 266 243 279 285 Q 306 278 320 293 L 320 320 L 0 320 Z")
            p.fill(p.green, "M 0 242 C 66 270 206 309 200 245 Q 219 293 264 301 L 320 308 L 320 320 L 0 320 Z")
        },
        world("palm-lagoon", "Palm Lagoon", 0xFFC391, tropic) { p in
            p.step("Set a big sun between two clouds.")
            p.round(p.gold, 169, 91, 67)
            p.cloud(71, 68, 0.84)
            p.cloud(252, 47, 0.8)
            p.step("Draw a flat sea and two far islands.")
            p.fill(p.blue, "M 0 106 L 320 106 L 320 320 L 0 320 Z")
            p.fill(p.dark, "M 0 116 L 0 75 Q 25 72 45 95 Q 79 90 90 116 Z")
            p.fill(p.dark, "M 238 116 Q 249 84 274 98 Q 294 66 320 72 L 320 116 Z")
            p.step("Nest a sandy island in a ring of foam.")
            p.round(p.light, 158, 211, 140, 50)
            p.fill(p.gold, "M 37 205 C 56 160 99 180 127 158 C 171 126 237 164 280 205 Q 167 266 37 205 Z")
            p.step("Bend two palms away from each other.")
            p.palm(135, 199, 0.99)
            p.palm(174, 211, 0.79, flip: true)
            p.step("Float a canoe among little ripples.")
            p.fill(p.red, "M 98 264 Q 197 289 268 256 Q 258 299 191 299 Q 114 299 98 264 Z")
            p.ink("M 146 306 L 199 254 M 27 276 Q 47 287 64 276 M 21 142 L 46 142 M 271 151 L 299 151 M 265 295 L 290 295")
        },
        world("iceberg-sound", "Iceberg Sound", 0x796DD6, arctic) { p in
            p.step("Sweep a ribbon across a starry sky.")
            p.fill(p.green, "M 0 10 C 97 141 209 -38 320 37 L 320 98 C 212 4 95 189 0 48 Z")
            p.ink("M 39 61 L 39 83 M 59 65 L 59 89 M 80 67 L 80 92 M 100 61 L 100 88")
            p.star(113, 24, 18)
            p.star(240, 95, 18)
            p.step("Meet snowy peaks with an icy sea.")
            p.peak(42, 183, 0.64)
            p.peak(286, 181, 0.62)
            p.fill(p.dark, "M 0 163 L 320 163 L 320 320 L 0 320 Z")
            p.step("Join sharp corners into a tall iceberg.")
            p.fill(p.light, "M 57 208 L 83 130 L 109 128 L 137 68 L 170 76 L 192 132 L 219 144 L 240 203 L 160 218 Z")
            p.fill(p.blue, "M 170 76 L 192 132 L 219 144 L 240 203 L 160 218 L 143 165 Z")
            p.ink("M 108 129 L 96 177 M 191 134 L 184 161")
            p.step("Flatten two ice floes into wide ovals.")
            p.round(p.green, 72, 254, 53, 14)
            p.round(p.light, 210, 280, 100, 25)
            p.step("Add a penguin with a tiny scarf.")
            p.round(p.dark, 238, 230, 34, 58)
            p.round(p.light, 233, 245, 23, 35)
            p.fill(p.gold, "M 221 201 L 190 211 L 221 220 Z")
            p.round(p.light, 231, 196, 6, 6, 3)
            p.fill(p.red, "M 204 215 Q 240 224 273 211 L 293 236 L 278 242 L 265 229 Q 235 239 202 229 Z")
        },
        world("surf-tunnel", "Surf Tunnel", 0xFFCE91, marine) { p in
            p.step("Place a sunset and two gliding gulls.")
            p.round(p.gold, 215, 147, 52)
            p.birds(258, 69)
            p.step("Slope a headland into the flat sea.")
            p.fill(p.green, "M 173 190 Q 192 155 246 156 L 286 113 L 320 106 L 320 204 Z")
            p.fill(p.blue, "M 0 182 L 320 182 L 320 320 L 0 320 Z")
            p.ink("M 212 199 L 258 199 M 266 215 L 306 215")
            p.step("Curl a giant wave around the sun.")
            p.fill(p.dark, "M 0 67 C 70 -3 193 29 167 128 C 104 94 93 244 233 254 Q 280 259 320 231 L 320 320 L 0 320 Z")
            p.fill(p.green, "M 0 100 Q 48 41 114 75 C 13 101 60 290 222 296 Q 76 314 0 211 Z")
            p.step("Loop a frothy cap over the curl.")
            p.fill(p.light, "M 0 48 Q 20 24 47 32 C 55 9 100 5 115 28 Q 157 16 168 52 C 216 55 204 127 174 129 Q 164 156 142 134 Q 123 119 146 101 Q 144 78 121 77 C 92 94 80 55 55 73 Q 24 62 0 94 Z")
            p.round(p.light, 220, 42, 11)
            p.step("Skim a striped surfboard across the water.")
            p.fill(p.red, "M 52 258 Q 141 210 285 256 Q 222 311 52 258 Z")
            p.fill(p.gold, "M 156 234 L 193 235 L 166 279 L 128 276 Z")
            p.ink("M 7 279 Q 39 309 99 304 M 58 122 Q 29 167 67 202")
        },
        world("harbor-homes", "Harbor Homes", 0xA3E5FD, metro) { p in
            p.step("Draw clouds over a green hillside.")
            p.cloud(69, 58, 0.9)
            p.cloud(239, 63)
            p.fill(p.green, "M 0 91 Q 71 52 175 114 Q 227 77 320 74 L 320 226 L 0 226 Z")
            p.step("Line the hill with four pointed roofs.")
            p.house(51, 174, 0.98, p.red, p.gold)
            p.house(124, 174, 1.24, p.gold, p.dark)
            p.house(201, 174, 0.92, p.light, p.red)
            p.house(269, 174, 1.1, p.blue, p.gold)
            p.step("Build a stone quay above the water.")
            p.fill(p.light, "M 0 173 L 320 173 L 320 207 L 0 207 Z")
            p.ink("M 0 191 L 320 191 M 37 174 L 37 190 M 132 174 L 132 190 M 234 174 L 234 190 M 82 191 L 82 206 M 182 191 L 182 206 M 284 191 L 284 206")
            p.fill(p.blue, "M 0 205 L 320 205 L 320 320 L 0 320 Z")
            p.step("Hoist two sails over a long hull.")
            p.sail(154, 282, 1.17)
            p.step("Hang a life ring above the ripples.")
            p.round(p.red, 257, 192, 26)
            p.round(p.light, 257, 192, 12)
            p.ink("M 36 285 L 92 285 M 167 289 L 206 289 M 227 253 L 277 253 M 255 269 L 299 269 M 108 303 L 139 303")
        }
    ]

    // MARK: - Reefs, rivers and ice
    // Keep the original file ID and paint slots, including the four fish at 13, 15, 17, 19.
    private static let reefWindow = Design(
        id: "masters-goldfish", title: "Goldfish Lookout", topic: .scenes, paper: 0x7CCFE5,
        palette: [0x273F70, 0x68C4CA, 0xFBD05D, 0xFC7447, 0xA1EAAA, 0xBBEFF8], steps: [
            "Cut the corners off a square. Draw four round bolts.",
            "Fit two circles inside the panel for a submarine window.",
            "Curve a sandy seabed along the bottom. Add a starfish.",
            "Grow wavy seaweed on both sides of the window.",
            "Give four goldfish fan tails and tiny eyes."
        ], parts: [
            patch(1, 0x273F70, "M 39 12 L 281 12 L 308 39 L 308 281 L 281 308 L 39 308 L 12 281 L 12 39 Z", 5),
            oval(1, 0xFBD05D, 46, 46, 12, 12, 4), oval(1, 0xFBD05D, 274, 46, 12, 12, 4),
            oval(1, 0xFBD05D, 46, 274, 12, 12, 4), oval(1, 0xFBD05D, 274, 274, 12, 12, 4),
            line(1, "M 41 51 L 51 41 M 269 51 L 279 41 M 41 279 L 51 269 M 269 279 L 279 269", 3),
            oval(2, 0xFBD05D, 160, 160, 135, 135, 5), oval(2, 0xBBEFF8, 160, 160, 116, 116, 5),
            patch(3, 0xFBD05D, "M 74 238 Q 119 207 167 227 Q 209 241 246 238 C 200 289 121 289 74 238 Z", 4),
            patch(3, 0xFC7447, "M 132 225 L 139 236 L 154 235 L 144 246 L 149 258 L 135 252 L 123 260 L 125 246 L 114 237 L 128 237 Z", 3),
            patch(4, 0x68C4CA, "M 90 225 C 95 190 44 179 78 117 C 70 170 117 181 90 225 Z", 4),
            patch(4, 0xA1EAAA, "M 238 218 C 241 192 280 169 245 110 C 257 164 212 180 238 218 Z", 4),
            shine(snow, "M 82 110 Q 107 64 156 64 M 179 66 L 191 69", 7),
            patch(5, 0xFC7447, "M 92 145 Q 112 121 142 142 L 158 128 L 155 157 L 141 151 Q 107 170 92 145 Z", 3.5), dot(5, 103, 145, 3.5),
            patch(5, 0xFC7447, "M 227 144 Q 205 127 185 149 L 167 137 L 169 168 L 185 158 Q 215 170 227 144 Z", 3.5), dot(5, 216, 145, 3.5),
            patch(5, 0xFC7447, "M 157 183 Q 134 161 111 182 L 93 171 L 94 204 L 111 192 Q 140 209 157 183 Z", 3.5), dot(5, 146, 183, 3.5),
            patch(5, 0xFC7447, "M 161 203 Q 172 174 207 185 L 226 168 L 224 202 L 209 195 Q 186 220 161 203 Z", 3.5), dot(5, 172, 199, 3.5)
        ], showConstruction: true)

    private static let water: [Design] = [
        reefWindow,
        world("coral-garden", "Coral Garden", 0x85EFFA, marine) { p in
            p.step("Fan out sunbeams below the waves.")
            p.fill(p.light, "M 71 0 L 119 0 L 18 204 L 0 170 Z")
            p.fill(p.light, "M 160 0 L 198 0 L 254 234 L 133 219 Z")
            p.fill(p.blue, "M 0 0 L 320 0 L 320 34 Q 270 56 216 29 Q 162 56 104 31 Q 53 53 0 31 Z")
            p.step("Overlap a rocky reef and sandy floor.")
            p.fill(p.dark, "M 0 135 Q 35 108 83 180 Q 208 253 250 151 Q 289 100 320 137 L 320 320 L 0 320 Z")
            p.fill(p.gold, "M 0 245 Q 96 205 171 245 Q 243 267 320 215 L 320 320 L 0 320 Z")
            p.step("Give two oval fish triangle tails.")
            for i in 0...1 {
                p.place(i == 0 ? 116 : 226, i == 0 ? 115 : 173, i == 0 ? 1 : 0.69, flip: i == 1) {
                    p.fill(p.gold, "M -36 0 L -77 -29 L -77 29 Z")
                    p.round(i == 0 ? p.red : p.green, 0, 0, 50, 34)
                    p.fill(p.light, "M -18 -32 Q -35 -1 -18 32 L 4 34 Q -9 0 4 -34 Z")
                    p.round(p.dark, 27, -6, 8, 8, 3)
                }
            }
            p.step("Branch the coral like a little tree.")
            p.fill(p.red, "M 45 301 L 45 256 Q 9 250 13 209 Q 24 193 30 215 Q 29 235 47 235 L 47 187 Q 56 168 65 187 L 65 251 Q 89 248 90 223 Q 99 208 107 225 Q 109 267 66 273 L 68 301 Z")
            p.step("Add sea leaves and three bubbles.")
            p.leaf(243, 294, 0.88)
            p.leaf(246, 297, 1.06, flip: true)
            p.round(p.light, 192, 97, 8)
            p.round(p.light, 215, 72, 13)
            p.round(p.light, 252, 90, 8)
        },
        world("sunken-treasure", "Sunken Treasure", 0x57DDE2, marine) { p in
            p.step("Space bubbles over a bumpy reef.")
            p.round(p.light, 205, 48, 16)
            p.round(p.light, 178, 80, 9)
            p.round(p.light, 235, 21, 7)
            p.fill(p.blue, "M 0 87 Q 66 84 78 170 L 225 172 Q 210 104 264 113 Q 268 53 320 63 L 320 320 L 0 320 Z")
            p.step("Tilt the wreck and its torn sail.")
            p.ink("M 123 161 L 70 21 M 38 66 L 133 31", 8)
            p.fill(p.light, "M 43 65 L 130 34 Q 129 75 168 105 L 139 99 L 137 126 L 103 110 L 85 138 Q 74 118 43 65 Z")
            p.fill(p.dark, "M 14 164 L 212 111 Q 201 196 88 224 Z")
            for i in 0...1 { p.round(p.gold, CGFloat(72 + i * 44), CGFloat(171 - i * 12), 10) }
            p.step("Sweep sand and leaves over the hull.")
            p.fill(p.green, "M 0 194 C 89 230 186 141 320 167 L 320 320 L 0 320 Z")
            p.leaf(85, 297, 1.05)
            p.leaf(89, 296, 0.68, flip: true)
            p.step("Hinge an arched lid above a chest.")
            p.fill(p.red, "M 138 218 L 146 166 Q 147 133 178 133 L 261 133 Q 293 133 293 168 L 292 218 Z")
            p.fill(p.dark, "M 157 215 L 165 159 L 273 159 L 272 215 Z")
            for x in [173, 217, 259] { p.round(p.gold, CGFloat(x), 203, 22) }
            p.step("Lock up the coins with a square clasp.")
            p.fill(p.red, "M 126 211 L 297 211 L 287 289 L 136 289 Z")
            p.fill(p.gold, "M 126 211 L 297 211 L 293 233 L 130 233 Z")
            p.fill(p.light, "M 193 220 L 231 220 L 231 257 L 193 257 Z")
            p.ink("M 212 233 L 212 244", 7)
            p.star(157, 26, 18)
        },
        world("kelp-palace", "Kelp Palace", 0x4DCFE3, dream) { p in
            p.step("Set a pearl moon above sea hills.")
            p.round(p.light, 163, 106, 84)
            p.fill(p.blue, "M 0 98 Q 102 75 162 178 Q 213 98 320 92 L 320 320 L 0 320 Z")
            p.step("Build three towers with round caps.")
            for x: CGFloat in [82, 238, 160] {
                p.place(x, 222, x == 160 ? 1.24 : 0.88) {
                    p.fill(p.gold, "M -36 0 L -36 -87 L 36 -87 L 36 0 Z")
                    p.fill(p.dark, "M -45 -87 C -46 -147 46 -147 45 -87 Z")
                    p.round(p.red, 0, -138, 10)
                    p.round(p.blue, 0, -63, 12)
                }
            }
            p.step("Open an arched door to a sandy path.")
            p.fill(p.red, "M 133 222 L 133 185 C 133 149 187 149 187 185 L 187 222 Z")
            p.fill(p.green, "M 0 200 Q 64 221 160 217 Q 237 222 320 192 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 138 218 L 182 218 C 131 265 253 251 261 320 L 99 320 C 219 265 78 270 138 218 Z")
            p.step("Wave tall strands of kelp up each side.")
            for x: CGFloat in [12, 308] {
                p.place(x, 289, 1, flip: x > 160) {
                    p.fill(p.dark, "M 0 0 C 46 -75 -31 -111 23 -196 C 10 -110 83 -86 22 0 Z")
                    p.leaf(25, 0, 0.89, flip: true)
                }
            }
            p.step("Scatter pearl bubbles around the domes.")
            p.round(p.light, 60, 53, 14)
            p.round(p.light, 87, 28, 8)
            p.round(p.light, 262, 34, 17)
        },
        world("jungle-falls", "Jungle Falls", 0xA6ECDF, grove) { p in
            p.step("Tuck the sun behind jungle canopies.")
            p.round(p.gold, 206, 67, 45)
            p.fill(p.dark, "M 0 44 Q 32 2 70 38 Q 122 24 133 64 Q 166 48 188 85 Q 193 59 243 65 Q 277 16 320 27 L 320 223 L 0 223 Z")
            p.step("Stack two long rocky ledges.")
            p.fill(p.green, "M 0 125 L 48 125 L 79 82 L 320 82 L 320 248 L 0 250 Z")
            p.fill(p.dark, "M 0 177 L 54 177 L 68 158 L 276 158 L 320 130 L 320 261 L 0 261 Z")
            p.step("Pour water over each ledge.")
            p.fill(p.blue, "M 141 82 L 247 82 Q 235 111 269 158 L 111 158 Q 148 124 141 82 Z")
            p.ink("M 169 99 Q 165 133 150 142 M 217 95 L 225 127")
            p.fill(p.light, "M 84 158 L 203 158 Q 193 209 235 249 L 45 249 Q 92 215 84 158 Z")
            p.ink("M 113 179 L 103 215 M 146 171 L 148 200 M 176 191 L 187 225")
            p.step("Bubble the foam into a wide pool.")
            p.fill(p.blue, "M 0 241 L 320 241 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 42 261 Q 22 236 68 231 Q 83 211 115 234 Q 149 213 164 230 Q 222 209 228 242 Q 266 243 245 264 Z")
            p.ink("M 98 284 L 139 284 M 148 297 L 203 297 M 166 276 L 214 276")
            p.step("Frame the pool with pointed leaves.")
            p.leaf(1, 314, 1.02, flip: true)
            p.leaf(299, 320, 1.1)
            p.leaf(270, 308, 0.77, flip: true)
            p.fill(p.green, "M 0 0 Q 84 1 77 91 Q 13 74 0 0 Z")
            p.ink("M 0 0 L 55 65 M 28 33 L 32 17 M 41 48 L 23 48")
        },
        world("moonlit-marsh", "Moonlit Marsh", 0x9098E6, night) { p in
            p.step("Draw a moon and its little stars.")
            p.moon(198, 56, 1.12)
            p.star(267, 81, 18)
            p.star(133, 46, 18)
            p.step("Curve marshy banks around the pond.")
            p.fill(p.dark, "M 0 85 Q 103 91 179 143 Q 264 102 320 127 L 320 320 L 0 320 Z")
            p.fill(p.blue, "M 0 163 Q 135 137 320 163 L 320 320 L 0 320 Z")
            p.ink("M 55 193 L 114 193 M 218 175 L 291 175 M 54 209 L 76 209")
            p.step("Hang willow leaves from a bent trunk.")
            p.fill(p.green, "M 0 226 L 0 50 Q 37 2 116 11 Q 137 38 100 76 L 94 48 Q 71 59 69 102 L 51 84 Q 25 133 45 226 Z")
            p.ink("M 15 184 Q 5 88 62 37 M 20 94 L 15 65")
            p.step("Give the heron an S neck and long legs.")
            p.ink("M 157 203 L 151 262 M 176 206 L 207 231 L 187 256", 5)
            p.fill(p.light, "M 88 208 Q 117 154 173 176 C 152 142 171 97 211 112 Q 238 135 207 145 C 165 146 239 199 180 215 Q 144 227 88 208 Z")
            p.fill(p.gold, "M 218 120 L 273 139 L 215 138 Z")
            p.ink("M 114 201 Q 160 172 170 196 Q 159 210 114 201 M 203 125 L 204 125", 5)
            p.step("Float lily pads beneath the bird.")
            p.round(p.green, 74, 268, 55, 22)
            p.round(p.green, 240, 289, 46, 17)
            p.fill(p.red, "M 78 267 Q 51 260 48 235 L 66 239 L 77 218 L 89 240 L 108 232 Q 104 261 78 267 Z")
        },
        world("glacier-cave", "Glacier Cave", 0xFFB6A3, arctic) { p in
            p.step("Nest a sunset behind snowy peaks.")
            p.round(p.gold, 183, 142, 47)
            p.peak(110, 211, 0.7)
            p.peak(235, 211, 0.54)
            p.step("Draw a frozen river with a zigzag crack.")
            p.fill(p.green, "M 0 191 L 320 191 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 159 192 L 174 192 L 150 225 L 215 254 L 135 320 L 76 320 L 180 257 L 129 226 Z")
            p.step("Arch an icy tunnel around the view.")
            p.fill(p.blue, "M 0 0 L 320 0 L 320 290 L 239 229 L 269 149 L 215 81 L 119 78 L 60 140 L 84 222 L 0 280 Z")
            p.fill(p.dark, "M 0 0 L 320 0 L 320 240 L 283 203 L 302 133 L 223 42 L 108 34 L 18 117 L 46 198 L 0 226 Z")
            p.step("Hang long icicles from the roof.")
            p.fill(p.light, "M 59 57 L 109 23 L 154 34 L 137 117 L 112 57 L 86 153 Z")
            p.fill(p.green, "M 224 34 L 275 72 L 257 145 Z")
            p.step("Grow sharp crystals in the corners.")
            p.crystals(44, 304, 0.87)
            p.crystals(253, 306, 1.12)
        }
    ]

    // MARK: - Mountain and desert trails
    private static let highlands: [Design] = [
        world("alpine-express", "Alpine Express", 0xA7E9F9, fjord) { p in
            p.step("Draw a sun and two snowy summits.")
            p.round(p.gold, 231, 66, 38)
            p.peak(80, 196, 1.24)
            p.peak(186, 197, 1.09)
            p.step("Dip a green valley behind the bridge.")
            p.fill(p.green, "M 0 145 Q 167 291 320 153 L 320 320 L 0 320 Z")
            p.fill(p.blue, "M 0 283 Q 122 236 320 266 L 320 320 L 0 320 Z")
            p.step("Repeat three arches under the rails.")
            p.fill(p.light, "M 0 189 L 320 189 L 320 283 L 290 283 L 290 246 C 290 197 224 197 224 246 L 224 286 L 196 286 L 196 246 C 196 197 126 197 126 246 L 126 286 L 98 286 L 98 246 C 98 197 30 197 30 246 L 30 283 L 0 283 Z")
            p.ink("M 0 187 L 320 187", 7)
            p.step("Round the train nose and add windows.")
            p.fill(p.red, "M 21 180 L 21 136 L 227 136 Q 252 137 285 165 Q 300 180 272 180 Z")
            p.ink("M 106 138 L 106 178 M 190 138 L 190 178")
            p.windows(33, 146, 3, 1)
            p.windows(119, 146, 3, 1)
            p.fill(p.light, "M 205 146 L 236 146 L 257 162 L 205 162 Z")
            p.step("Plant firs at both ends of the bridge.")
            p.pine(39, 310, 0.85, p.dark)
            p.pine(247, 308, 0.66)
            p.pine(296, 318, 1.12, p.dark)
        },
        world("summit-station", "Summit Station", 0x8ED6FC, fjord) { p in
            p.step("Puff a cloud above a snowy peak.")
            p.cloud(93, 52, 0.79)
            p.peak(237, 246, 1.13)
            p.step("Cross two slopes and plant firs.")
            p.fill(p.green, "M 0 166 Q 141 182 320 299 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 0 302 Q 180 281 320 172 L 320 320 L 0 320 Z")
            p.pine(235, 285, 0.61, p.dark)
            p.pine(282, 293, 0.94)
            p.step("String two slanted cables to a post.")
            p.ink("M 0 141 L 320 12 M 0 163 L 320 34 M 28 242 L 28 130 M 6 137 L 56 117", 6)
            p.step("Hang a rounded cabin from a short arm.")
            p.ink("M 127 89 L 159 76 M 143 83 L 143 121", 7)
            p.fill(p.red, "M 72 165 Q 75 119 104 119 L 182 119 Q 211 119 214 165 L 214 206 Q 214 232 188 232 L 98 232 Q 72 232 72 206 Z")
            p.step("Fit wide windows and a stripe below.")
            p.fill(p.light, "M 90 181 L 95 141 L 132 141 L 132 181 Z")
            p.fill(p.blue, "M 151 181 L 151 141 L 190 141 L 196 181 Z")
            p.fill(p.gold, "M 72 197 L 214 197 L 213 211 L 73 211 Z")
        },
        world("tent-lake", "Tent by the Lake", 0x7163BC, night) { p in
            p.step("Light the night with stars and a moon.")
            p.moon(232, 60)
            p.star(47, 49, 18)
            p.star(165, 52, 18)
            p.star(286, 104, 18)
            p.step("Draw mountain peaks and a still lake.")
            p.peak(102, 181, 1.03)
            p.peak(186, 181, 0.61)
            p.fill(p.blue, "M 0 156 L 320 156 L 320 320 L 0 320 Z")
            p.ink("M 202 174 L 260 174 M 218 188 L 241 188 M 157 199 L 181 199")
            p.step("Plant tall firs along the near shore.")
            p.fill(p.green, "M 0 170 Q 172 245 320 202 L 320 320 L 0 320 Z")
            p.pine(43, 230, 1.28, p.dark)
            p.pine(279, 239, 1.04, p.dark)
            p.step("Pitch a tent from two triangles.")
            p.fill(p.red, "M 23 276 L 81 149 L 149 155 L 209 266 L 135 276 Z")
            p.fill(p.gold, "M 23 276 L 81 149 L 140 276 Z")
            p.fill(p.dark, "M 53 276 L 82 216 L 113 276 Z")
            p.step("Curl a flame over crossed logs.")
            p.ink("M 203 303 L 283 281 M 204 281 L 284 303", 10)
            p.fill(p.red, "M 238 285 C 178 269 244 230 228 198 Q 264 215 258 244 L 277 232 Q 286 277 238 285 Z")
            p.fill(p.gold, "M 243 284 Q 216 271 244 244 Q 271 271 243 284 Z")
        },
        world("cactus-highway", "Cactus Highway", 0x84E2EC, clay) { p in
            p.step("Set the sun between two clouds.")
            p.round(p.gold, 169, 99, 60)
            p.cloud(63, 54, 0.85)
            p.cloud(260, 74, 0.82)
            p.step("Step down the sides of two mesas.")
            p.fill(p.red, "M 0 139 L 20 119 L 26 77 L 69 77 L 79 116 L 106 116 L 128 165 L 0 165 Z")
            p.fill(p.dark, "M 173 174 L 213 136 L 224 104 L 269 104 L 277 129 L 303 129 L 320 153 L 320 179 Z")
            p.ink("M 47 93 L 57 133 M 245 118 L 237 141")
            p.step("Wind a road across the desert floor.")
            p.fill(p.gold, "M 0 158 L 320 158 L 320 320 L 0 320 Z")
            p.fill(p.dark, "M 136 158 L 156 158 C 356 197 92 214 284 320 L 55 320 C -11 206 309 214 136 158 Z")
            p.step("Widen the center dashes as you go.")
            p.ink("M 182 168 L 200 175 M 211 186 L 206 196", 3)
            p.fill(p.light, "M 172 212 L 183 212 L 161 234 L 144 234 Z")
            p.fill(p.light, "M 110 262 L 133 262 L 152 303 L 115 303 Z")
            p.step("Bend cactus arms beside the road.")
            p.cactus(52, 242, 0.93)
            p.cactus(272, 270, 0.8)
        },
        world("oasis-steps", "Oasis Steps", 0x8CDDF0, clay) { p in
            p.step("Draw a sun with two soaring birds.")
            p.round(p.light, 232, 64, 42)
            p.birds(62, 33)
            p.step("Divide two pyramids into sunny sides.")
            for i in 0...1 {
                p.place(i == 0 ? 216 : 115, i == 0 ? 170 : 197, i == 0 ? 0.73 : 1) {
                    p.fill(p.gold, "M -110 0 L 0 -138 L 112 0 Z")
                    p.fill(p.red, "M 0 -138 L 112 0 L 26 0 Z")
                    p.ink("M -42 -51 L -10 -51 M -26 -51 L -26 -37 M -65 -23 L -41 -23")
                }
            }
            p.step("Roll dunes past the pyramid bases.")
            p.fill(p.light, "M 0 147 Q 111 218 320 138 L 320 320 L 0 320 Z")
            p.fill(p.gold, "M 0 236 Q 121 158 320 202 L 320 320 L 0 320 Z")
            p.step("Curl an oasis around a sandy spit.")
            p.fill(p.blue, "M 0 258 C 69 244 53 195 180 213 Q 284 216 320 278 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 320 205 C 285 234 154 216 154 258 Q 201 293 320 287 Z")
            p.step("Lean a palm over short ripples.")
            p.palm(221, 255, 0.97, flip: true)
            p.ink("M 70 274 L 112 274 M 95 291 L 161 291 M 104 237 L 130 237")
        },
        world("lava-island", "Lava Island", 0xFFA466, dusk) { p in
            p.step("Build a plume from round smoke puffs.")
            p.fill(p.dark, "M 121 113 Q 70 105 85 71 C 26 56 88 -8 134 26 Q 176 -4 200 36 Q 249 20 244 72 Q 292 100 207 120 Z")
            p.round(p.light, 279, 42, 17)
            p.round(p.light, 43, 93, 13)
            p.step("Slope a volcano down to the sea.")
            p.fill(p.dark, "M 0 228 Q 87 198 116 111 L 209 111 Q 232 186 320 219 L 320 260 L 0 260 Z")
            p.step("Splash lava up and down the cone.")
            p.fill(p.red, "M 116 111 Q 107 69 67 86 Q 95 53 137 87 Q 126 59 145 33 L 172 86 Q 188 54 219 67 L 209 111 Q 217 146 248 180 Q 190 156 193 132 L 178 135 L 169 170 L 185 217 L 128 217 L 152 165 L 149 133 Q 128 135 84 172 Z")
            p.fill(p.gold, "M 118 111 Q 167 95 210 111 Q 161 132 118 111 Z")
            p.step("Stack waves across the island.")
            p.fill(p.blue, "M 0 220 Q 46 209 83 225 Q 144 202 214 223 Q 272 204 320 222 L 320 320 L 0 320 Z")
            p.fill(p.green, "M 0 249 Q 42 233 98 254 Q 162 233 235 257 Q 275 238 320 245 L 320 320 L 0 320 Z")
            p.step("Break the water with sharp rocks.")
            p.fill(p.dark, "M 0 320 L 0 260 L 48 244 L 108 320 Z")
            p.fill(p.dark, "M 202 320 L 246 276 L 274 283 L 320 230 L 320 320 Z")
            p.ink("M 116 280 L 149 280 M 166 294 L 195 294")
        }
    ]

    // MARK: - Gardens and fields
    private static let country: [Design] = [
        world("treetop-hideout", "Treetop Hideout", 0xAFE8F7, grove) { p in
            p.step("Roll two hills behind a leafy treetop.")
            p.fill(p.green, "M 0 202 Q 76 139 241 227 L 320 320 L 0 320 Z")
            p.fill(p.dark, "M 0 280 Q 135 229 320 190 L 320 320 L 0 320 Z")
            p.fill(p.green, "M 61 153 C -24 151 3 72 35 81 C 11 20 85 1 124 35 C 154 -6 218 8 219 41 C 276 6 317 68 288 94 Q 339 154 235 156 Z")
            p.step("Fork a thick trunk into two branches.")
            p.fill(p.gold, "M 118 290 Q 146 228 121 179 L 43 146 L 49 121 L 156 159 L 241 111 L 253 127 L 182 187 Q 166 248 211 290 Z")
            p.ink("M 154 272 Q 142 246 151 207")
            p.step("Set a little house on a long platform.")
            p.house(145, 167, 1.24, p.red, p.light)
            p.fill(p.gold, "M 64 160 L 217 160 L 217 178 L 64 178 Z")
            p.step("Lean a ladder against the platform.")
            p.ink("M 75 176 L 38 288 M 110 176 L 73 288 M 68 198 L 103 198 M 61 220 L 95 220 M 54 242 L 88 242 M 46 264 L 81 264", 6)
            p.step("Hang a tire swing from a branch.")
            p.ink("M 244 124 L 244 196", 5)
            p.round(p.blue, 244, 223, 32)
            p.round(p.green, 244, 223, 14)
        },
        world("tulip-windmill", "Tulip Windmill", 0x85DCEA, orchard) { p in
            p.step("Draw two clouds and a rolling hill.")
            p.cloud(59, 62, 0.94)
            p.cloud(249, 118, 0.94)
            p.fill(p.green, "M 0 138 Q 89 114 185 157 Q 249 139 320 141 L 320 320 L 0 320 Z")
            p.step("Taper the mill and top it with a dome.")
            p.fill(p.light, "M 117 199 L 137 85 L 199 85 L 218 199 Z")
            p.fill(p.red, "M 123 85 Q 168 5 212 85 Z")
            p.fill(p.blue, "M 153 197 L 153 170 Q 168 150 183 170 L 183 197 Z")
            p.step("Fan four sails from a circle.")
            p.fill(p.gold, "M 168 94 L 91 40 L 112 15 Z")
            p.fill(p.gold, "M 168 94 L 223 17 L 246 40 Z")
            p.fill(p.gold, "M 168 94 L 243 149 L 223 176 Z")
            p.fill(p.gold, "M 168 94 L 114 173 L 91 150 Z")
            p.round(p.red, 168, 94, 15)
            p.step("Spread bright rows across the field.")
            p.fill(p.dark, "M 0 194 L 320 194 L 320 320 L 0 320 Z")
            p.fill(p.red, "M 0 320 L 0 257 L 90 194 L 115 194 L 47 320 Z")
            p.fill(p.gold, "M 96 320 L 142 194 L 170 194 L 181 320 Z")
            p.fill(p.green, "M 231 320 L 196 194 L 227 194 L 320 320 Z")
            p.step("Plant three tulips with pointed petals.")
            for x: CGFloat in [52, 148, 260] {
                p.place(x, 317, x == 148 ? 0.81 : 1) {
                    p.ink("M 0 0 L 0 -49", 6)
                    p.fill(p.green, "M 0 -4 Q -34 -13 -37 -39 Q -8 -40 0 -4 Z")
                    p.fill(x == 52 ? p.gold : p.red, "M -27 -79 L -10 -67 L 0 -88 L 12 -67 L 28 -79 Q 31 -38 0 -37 Q -32 -38 -27 -79 Z")
                }
            }
        },
        world("pumpkin-farm", "Pumpkin Farm", 0xFFE599, orchard) { p in
            p.step("Draw a low sun behind hilly fields.")
            p.round(p.gold, 231, 82, 61)
            p.fill(p.green, "M 0 94 Q 120 118 177 155 Q 251 114 320 125 L 320 320 L 0 320 Z")
            p.step("Round the top of a tall silo.")
            p.fill(p.light, "M 48 198 L 48 67 L 118 67 L 118 198 Z")
            p.fill(p.blue, "M 41 67 C 45 13 121 13 126 67 Z")
            p.ink("M 48 95 L 115 95 M 48 121 L 115 121 M 48 147 L 115 147")
            p.step("Give the barn a bent roof and X doors.")
            p.fill(p.red, "M 100 199 L 100 124 L 124 79 L 179 56 L 235 79 L 259 124 L 259 199 Z")
            p.ink("M 92 128 L 119 74 L 179 48 L 240 74 L 267 128", 8)
            p.round(p.gold, 179, 99, 16)
            p.fill(p.dark, "M 146 199 L 146 135 L 212 135 L 212 199 Z")
            p.ink("M 146 135 L 212 199 M 146 199 L 212 135")
            p.step("Curve a dirt lane past a short fence.")
            p.fill(p.gold, "M 147 199 L 212 199 Q 143 242 314 320 L 116 320 Q 71 251 147 199 Z")
            p.ink("M 21 171 L 21 220 M 68 171 L 68 220 M 1 184 L 100 184 M 1 205 L 100 205", 7)
            p.step("Stack ovals to make two pumpkins.")
            for x: CGFloat in [80, 246] {
                p.place(x, x == 80 ? 268 : 236, x == 80 ? 1 : 0.8) {
                    p.ink("M 0 -19 Q -6 -48 14 -55", 8)
                    p.round(p.red, 0, 0, 57, 33)
                    p.round(p.gold, 0, 0, 26, 34)
                }
            }
        },
        world("tea-garden", "Tea Garden", 0xFFD4D7, blossom) { p in
            p.step("Nest the sun behind a snowy peak.")
            p.round(p.gold, 204, 76, 49)
            p.peak(142, 223, 0.68)
            p.step("Layer two hills and a garden path.")
            p.fill(p.green, "M 0 141 Q 91 146 202 209 Q 245 161 320 155 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 145 196 L 178 196 C 92 246 217 240 244 320 L 61 320 C 218 262 66 242 145 196 Z")
            p.step("Raise twin posts and join them at the top.")
            for x: CGFloat in [79, 242] {
                p.place(x, 237) {
                    p.fill(p.red, "M -13 0 L -13 -177 L 13 -177 L 13 0 Z")
                    p.fill(p.dark, "M -19 0 L -19 -29 L 19 -29 L 19 0 Z")
                }
            }
            p.fill(p.red, "M 47 99 L 273 99 L 273 117 L 47 117 Z")
            p.step("Sweep the ends of the gate roof up.")
            p.fill(p.dark, "M 26 39 Q 163 75 294 39 L 279 68 Q 164 93 41 68 Z")
            p.fill(p.gold, "M 147 74 L 173 74 L 173 111 L 147 111 Z")
            p.step("Scatter petals beside the path.")
            p.flower(44, 265, 1)
            p.flower(269, 261, 1.06)
            p.flower(227, 288, 0.63)
        },
        world("bamboo-bridge", "Bamboo Bridge", 0xA6ECDF, grove) { p in
            p.step("Sketch puffy clouds above green hills.")
            p.cloud(130, 62, 0.79)
            p.cloud(208, 87, 0.64)
            p.fill(p.green, "M 0 82 Q 96 86 165 159 Q 235 99 320 89 L 320 320 L 0 320 Z")
            p.step("Curve a quiet stream between the banks.")
            p.fill(p.blue, "M 128 157 L 195 157 Q 184 214 320 261 L 320 320 L 0 320 L 0 250 Q 134 222 128 157 Z")
            p.ink("M 115 231 L 177 231 M 170 248 L 223 248 M 78 250 L 109 250")
            p.step("Arch a footbridge over the water.")
            p.fill(p.red, "M 29 212 C 46 89 275 89 291 212 L 239 212 C 220 145 98 145 81 212 Z")
            p.ink("M 29 186 C 55 71 266 71 291 186 M 73 127 L 73 150 M 114 107 L 114 127 M 160 99 L 160 119 M 206 106 L 206 127 M 247 126 L 247 151")
            p.step("Divide tall bamboo into short sections.")
            for x: CGFloat in [28, 292] {
                p.place(x, 255, 1, flip: x > 160) {
                    p.fill(p.dark, "M -13 0 L -13 -255 L 14 -255 L 14 0 Z")
                    p.ink("M -15 -63 L 16 -63 M -15 -134 L 16 -134 M -15 -199 L 16 -199", 6)
                    p.fill(p.green, "M 14 -141 Q 15 -206 65 -203 Q 59 -167 14 -141 Z")
                }
            }
            p.step("Float a flower on wide lily pads.")
            p.round(p.dark, 114, 281, 60, 19)
            p.round(p.green, 230, 288, 42, 14)
            p.flower(119, 265, 0.83)
        },
        world("sky-festival", "Sky Festival", 0xA3E5FD, tropic) { p in
            p.step("Spread three clouds across the sky.")
            p.cloud(62, 62, 0.93)
            p.cloud(269, 161, 0.98)
            p.cloud(149, 183, 0.66)
            p.step("Curve bright fields over each other.")
            p.fill(p.green, "M 0 182 Q 151 179 320 320 L 0 320 Z")
            p.fill(p.blue, "M 0 320 Q 162 188 320 181 L 320 320 Z")
            p.fill(p.gold, "M 97 320 Q 220 222 320 211 L 320 320 Z")
            p.ink("M 98 205 L 14 246 M 223 247 L 243 320 M 280 221 L 318 293")
            p.step("Tuck a village into the valley.")
            p.house(47, 253, 0.59, p.light, p.red)
            p.house(114, 260, 0.7, p.gold, p.dark)
            p.step("Stripe a big balloon over a basket.")
            p.balloon(155, 200, 1.09, p.red)
            p.step("Float a smaller balloon farther away.")
            p.balloon(267, 109, 0.55, p.green)
        }
    ]

    // MARK: - Streets and fairgrounds
    private static let city: [Design] = [
        world("neon-avenue", "Neon Avenue", 0xFEA3AF, neon) { p in
            p.step("Stripe the sunset with three lines.")
            p.round(p.gold, 160, 117, 67)
            p.ink("M 96 99 L 224 99 M 94 118 L 226 118 M 98 137 L 222 137")
            p.step("Line up towers on each side.")
            p.fill(p.blue, "M 0 228 L 0 88 L 97 88 L 97 128 L 134 128 L 134 189 L 173 189 L 173 145 L 205 145 L 205 103 L 320 103 L 320 228 Z")
            for x: CGFloat in [0, 320] {
                p.place(x, 0, 1, flip: x > 0) {
                    p.fill(p.dark, "M 0 0 L 68 43 L 68 231 L 0 260 Z")
                    p.windows(20, 61, x == 0 ? 2 : 1, 3, p.green)
                    p.windows(81, 146, 2, 1)
                }
            }
            p.step("Widen the avenue toward your feet.")
            p.fill(p.green, "M 0 256 L 128 191 L 190 191 L 320 256 L 320 320 L 0 320 Z")
            p.fill(p.dark, "M 0 307 L 135 191 L 184 191 L 320 307 L 320 320 L 0 320 Z")
            p.step("Space out stripes on a crosswalk.")
            p.fill(p.light, "M 44 302 L 90 252 L 115 252 L 83 302 Z")
            p.fill(p.light, "M 121 302 L 134 252 L 156 252 L 155 302 Z")
            p.fill(p.light, "M 188 302 L 178 252 L 199 252 L 223 302 Z")
            p.fill(p.light, "M 253 302 L 218 252 L 237 252 L 287 302 Z")
            p.step("Hang bright arrow and star signs.")
            p.fill(p.red, "M 13 154 L 50 154 L 50 139 L 81 173 L 50 210 L 50 193 L 13 193 Z")
            p.round(p.red, 245, 98, 36)
            p.star(245, 98, 23)
        },
        world("cable-bay", "Cable Bay", 0xFFD8B6, metro) { p in
            p.step("Set the sun behind a stepped skyline.")
            p.round(p.gold, 178, 85, 57)
            p.fill(p.dark, "M 0 191 L 0 95 L 38 95 L 38 125 L 88 125 L 88 100 L 125 100 L 125 142 L 198 142 L 198 116 L 227 116 L 227 63 L 274 63 L 274 119 L 320 119 L 320 199 Z")
            p.windows(110, 125, 1, 1)
            p.windows(237, 114, 1, 2, p.gold)
            p.step("Draw two piers rising from the bay.")
            p.fill(p.blue, "M 0 181 L 320 181 L 320 320 L 0 320 Z")
            for x: CGFloat in [65, 274] {
                p.place(x, 210, x == 65 ? 1 : 0.84) {
                    p.fill(p.red, "M -14 0 L -9 -180 L 9 -180 L 14 0 Z")
                    p.fill(p.light, "M -23 0 L 23 0 L 23 19 L -23 19 Z")
                }
            }
            p.step("Swoop a cable from tower to tower.")
            p.ink("M 0 120 Q 39 100 65 45 Q 157 185 274 72 Q 294 104 320 115 M 104 89 L 104 160 M 144 111 L 144 160 M 184 116 L 184 160 M 224 105 L 224 160", 5)
            p.fill(p.red, "M 0 155 L 320 155 L 320 174 L 0 174 Z")
            p.step("Sail under the bridge on a little boat.")
            p.sail(170, 265, 0.85)
            p.step("Layer two rolling waves in front.")
            p.fill(p.green, "M 0 248 Q 78 290 150 280 Q 229 263 320 279 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 0 296 Q 90 276 163 304 Q 246 269 320 300 L 320 320 L 0 320 Z")
        },
        world("night-carnival", "Night Carnival", 0x9E7CDE, dusk) { p in
            p.step("Dress a moonlit sky with three stars.")
            p.moon(258, 46, 0.86)
            p.star(34, 41, 18)
            p.star(185, 26, 17)
            p.star(271, 160, 19)
            p.step("Set a big wheel above the fairground.")
            p.fill(p.green, "M 0 242 Q 126 222 320 246 L 320 320 L 0 320 Z")
            p.round(p.blue, 108, 121, 82)
            p.ink("M 108 39 L 108 203 M 37 80 L 179 162 M 37 162 L 179 80 M 108 121 L 55 275 M 108 121 L 161 275", 6)
            p.round(p.gold, 108, 121, 15)
            p.step("Hang six cabins from the wheel.")
            for (x,y) in [(108,39),(179,80),(179,162),(108,203),(37,162),(37,80)] {
                p.place(CGFloat(x), CGFloat(y)) {
                    p.fill(p.red, "M -18 -3 L 18 -3 L 14 20 L -14 20 Z")
                }
            }
            p.step("Raise a striped tent beside the wheel.")
            p.fill(p.light, "M 152 288 L 152 221 L 229 141 L 306 221 L 306 288 Z")
            p.fill(p.red, "M 152 288 L 152 221 L 229 141 L 191 221 L 191 288 Z")
            p.fill(p.red, "M 306 288 L 306 221 L 229 141 L 267 221 L 267 288 Z")
            p.ink("M 145 221 L 312 221", 6)
            p.step("Open the flap and fly a flag.")
            p.fill(p.dark, "M 202 288 L 229 229 L 256 288 Z")
            p.ink("M 229 141 L 229 97")
            p.fill(p.gold, "M 229 97 L 278 110 L 229 127 Z")
        },
        world("canal-steps", "Canal Steps", 0xA1E2FF, metro) { p in
            p.step("Put a cloud behind the far rooftops.")
            p.cloud(159, 58)
            p.fill(p.green, "M 79 172 L 79 100 L 123 67 L 166 100 L 166 172 Z")
            p.fill(p.gold, "M 150 172 L 150 90 L 199 47 L 248 90 L 248 172 Z")
            p.round(p.light, 120, 97, 9)
            p.round(p.red, 199, 89, 15)
            p.step("Draw a canal and a stone arch.")
            p.fill(p.blue, "M 0 173 L 320 173 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 34 197 C 59 89 261 89 286 197 L 219 197 C 205 146 117 146 101 197 Z")
            p.ink("M 141 117 L 145 157 M 179 117 L 175 157")
            p.step("Frame the canal with tall windowed walls.")
            p.fill(p.red, "M 0 16 L 82 66 L 82 213 L 0 262 Z")
            p.fill(p.green, "M 320 2 L 241 51 L 241 211 L 320 258 Z")
            p.windows(22, 81, 2, 4)
            p.windows(266, 67, 2, 4, p.gold)
            p.step("Step down to the rippling water.")
            p.fill(p.gold, "M 0 254 L 78 211 L 78 237 L 108 237 L 108 259 L 130 259 L 130 282 L 0 320 Z")
            p.ink("M 0 276 L 78 237 M 19 294 L 108 259 M 141 209 L 183 209 M 193 300 L 238 300")
            p.step("Scoop a gondola with upturned ends.")
            p.fill(p.dark, "M 124 220 Q 176 266 298 230 Q 276 286 187 278 Q 141 275 124 220 Z")
            p.ink("M 181 286 L 233 179", 6)
        },
        world("old-town-square", "Old Town Square", 0x93DBF9, clay) { p in
            p.step("Build rows of houses beside the square.")
            p.cloud(63, 56, 0.77)
            p.cloud(263, 65, 0.91)
            p.house(45, 202, 1.01, p.gold, p.red)
            p.fill(p.green, "M 75 202 L 75 126 L 103 85 L 136 126 L 136 202 Z")
            p.house(258, 202, 1.27, p.red, p.light)
            p.step("Top a clock tower with a pointed roof.")
            p.fill(p.light, "M 121 202 L 121 72 L 207 72 L 207 202 Z")
            p.fill(p.dark, "M 110 72 L 164 12 L 218 72 Z")
            p.round(p.gold, 164, 112, 31)
            p.ink("M 164 91 L 164 112 L 178 119", 5)
            p.step("Fan paving lines across the square.")
            p.fill(p.gold, "M 0 201 L 320 201 L 320 320 L 0 320 Z")
            p.ink("M 0 255 L 320 255 M 0 293 L 320 293 M 0 308 L 124 202 M 94 320 L 148 201 M 216 320 L 181 201 M 320 308 L 204 202")
            p.step("Stack two bowls for the fountain.")
            p.fill(p.light, "M 120 282 L 149 198 L 178 198 L 208 282 Z")
            p.fill(p.blue, "M 59 238 L 265 238 Q 249 294 163 294 Q 75 294 59 238 Z")
            p.fill(p.green, "M 99 180 L 228 180 Q 215 210 163 210 Q 111 210 99 180 Z")
            p.step("Spray water in two great arcs.")
            p.fill(p.blue, "M 153 180 C 115 103 41 142 55 211 Q 84 127 129 180 Z")
            p.fill(p.blue, "M 175 180 C 207 103 286 140 272 211 Q 243 127 199 180 Z")
        },
        world("coaster-cove", "Coaster Cove", 0x91E1FF, tropic) { p in
            p.step("Float clouds over the seaside park.")
            p.cloud(185, 76)
            p.cloud(270, 114, 0.7)
            p.fill(p.blue, "M 0 192 L 320 192 L 320 320 L 0 320 Z")
            p.step("Raise struts for the roller coaster.")
            p.ink("M 18 236 L 51 84 L 78 231 M 71 223 L 98 58 L 130 217 M 156 218 L 177 147 L 205 219 M 215 226 L 245 170 L 273 236 M 265 226 L 304 120 L 316 241", 6)
            p.step("Curve twin rails over a steep hill.")
            p.fill(p.gold, "M 0 148 C 84 -66 122 67 178 131 Q 242 212 320 61 L 320 93 Q 249 227 171 152 C 100 73 86 -14 0 185 Z")
            p.step("Send a little car down the track.")
            p.fill(p.red, "M 135 67 L 162 42 L 209 99 L 177 127 Z")
            p.round(p.dark, 144, 81, 10)
            p.round(p.dark, 170, 118, 10)
            p.step("Stripe a snack stand on the pier.")
            p.fill(p.green, "M 0 233 Q 160 193 320 223 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 64 299 L 64 225 L 242 225 L 242 299 Z")
            p.fill(p.dark, "M 89 282 L 89 223 L 217 223 L 217 282 Z")
            p.fill(p.red, "M 38 233 L 72 186 L 232 186 L 268 233 Z")
            p.fill(p.light, "M 82 233 L 108 186 L 137 186 L 126 233 Z")
            p.fill(p.light, "M 181 233 L 168 186 L 199 186 L 224 233 Z")
        }
    ]

    // MARK: - Storybook worlds
    private static let fantasy: [Design] = [
        world("castle-cloud", "Castle on a Cloud", 0x9FE5FF, dream) { p in
            p.step("Bend three rainbow bands overhead.")
            p.fill(p.red, "M 0 170 C 10 -54 310 -54 320 170 L 320 232 L 0 232 Z")
            p.fill(p.gold, "M 21 176 C 38 -21 282 -21 299 176 L 299 232 L 21 232 Z")
            p.fill(p.green, "M 48 177 C 60 17 260 17 272 177 L 272 232 L 48 232 Z")
            p.fill(p.blue, "M 72 185 C 89 53 231 53 248 185 L 248 232 L 72 232 Z")
            p.step("Raise a keep with a zigzag top.")
            p.fill(p.light, "M 112 248 L 112 104 L 132 104 L 132 124 L 150 124 L 150 104 L 170 104 L 170 124 L 188 124 L 188 104 L 208 104 L 208 248 Z")
            p.round(p.gold, 160, 155, 15)
            p.step("Cap the side towers with tall cones.")
            for x: CGFloat in [86, 234] {
                p.place(x, 242) {
                    p.fill(p.dark, "M -26 0 L -26 -95 L 26 -95 L 26 0 Z")
                    p.fill(p.red, "M -37 -95 L 0 -162 L 37 -95 Z")
                    p.round(p.light, 0, -62, 10, 17)
                }
            }
            p.step("Open an arched gate onto the clouds.")
            p.fill(p.red, "M 134 245 L 134 208 C 134 171 186 171 186 208 L 186 245 Z")
            p.fill(p.light, "M 0 215 Q 24 179 56 216 Q 96 200 118 233 Q 160 213 202 233 Q 235 198 263 216 Q 281 180 320 203 L 320 320 L 0 320 Z")
            p.step("Sprinkle golden stars on the clouds.")
            p.star(77, 260, 24)
            p.star(159, 280, 28)
            p.star(249, 259, 22)
        },
        world("mushroom-lane", "Mushroom Lane", 0xFFD49D, grove) { p in
            p.step("Draw a forest of tall round trees.")
            p.ink("M 45 80 L 45 210", 13)
            for x: CGFloat in [45, 136, 258] {
                p.round(p.dark, x, x == 136 ? 62 : 83, 53, 78)
            }
            p.step("Curve a lane across a grassy hill.")
            p.fill(p.green, "M 0 213 Q 175 111 320 177 L 320 320 L 0 320 Z")
            p.fill(p.gold, "M 86 205 L 119 205 C 120 251 263 239 231 320 L 66 320 C 213 256 49 260 86 205 Z")
            p.step("Round two cottages like mushroom stems.")
            for x: CGFloat in [86, 211] {
                p.place(x, x == 86 ? 222 : 233, x == 86 ? 0.73 : 1) {
                    p.fill(p.light, "M -61 0 Q -38 -57 -52 -103 L 53 -103 Q 38 -49 64 0 Z")
                    p.fill(p.blue, "M -21 0 L -21 -33 Q 0 -68 21 -33 L 21 0 Z")
                    p.round(p.gold, 0, -77, 14)
                }
            }
            p.step("Spread spotted caps over the houses.")
            for x: CGFloat in [86, 211] {
                p.place(x, x == 86 ? 156 : 137, x == 86 ? 0.79 : 1) {
                    p.fill(p.red, "M -87 -14 C -62 -124 53 -154 89 -14 Q 102 13 0 1 Q -106 13 -87 -14 Z")
                    p.round(p.light, -38, -41, 14)
                    p.round(p.light, 7, -71, 18)
                    p.round(p.gold, 46, -29, 12)
                }
            }
            p.step("Grow big flowers along the lane.")
            p.flower(51, 268, 0.89)
            p.flower(273, 278, 0.97)
        },
        world("crystal-gateway", "Crystal Gateway", 0x7365C7, neon) { p in
            p.step("Cut a rocky valley beneath three stars.")
            p.star(44, 51, 21)
            p.star(249, 40, 18)
            p.star(284, 78, 18)
            p.fill(p.dark, "M 0 87 L 75 147 L 136 117 L 199 170 L 320 106 L 320 320 L 0 320 Z")
            p.step("Raise a giant glowing archway.")
            p.fill(p.blue, "M 53 228 L 72 77 L 154 18 L 235 56 L 267 213 Z")
            p.fill(p.green, "M 89 227 L 101 92 L 156 55 L 210 82 L 233 215 Z")
            p.ink("M 58 183 L 91 175 M 67 113 L 99 118 M 223 142 L 251 133 M 235 56 L 210 82 M 72 77 L 101 92")
            p.step("Float a diamond over a star.")
            p.fill(p.red, "M 128 43 L 154 6 L 184 40 L 156 78 Z")
            p.star(157, 145, 52)
            p.step("Widen the steps toward the bottom.")
            p.fill(p.red, "M 86 205 L 234 205 L 234 228 L 260 228 L 260 252 L 286 252 L 286 278 L 320 278 L 320 320 L 0 320 L 0 278 L 34 278 L 34 252 L 60 252 L 60 228 L 86 228 Z")
            p.ink("M 86 228 L 234 228 M 60 252 L 260 252 M 34 278 L 286 278 M 0 306 L 320 306")
            p.step("Grow pointed crystals on both sides.")
            p.crystals(57, 294, 1.16)
            p.crystals(266, 293, 0.96)
        },
        world("candy-peaks", "Candy Peaks", 0xFFC7E4, dream) { p in
            p.step("Round two sweet hills under a cloud.")
            p.cloud(211, 52, 0.86)
            p.fill(p.dark, "M 0 165 Q 50 -53 167 133 Q 271 -32 320 128 L 320 320 L 0 320 Z")
            p.step("Drip thick icing over each hill.")
            p.fill(p.light, "M 15 115 Q 65 -16 154 113 Q 147 155 118 123 C 106 108 113 170 87 159 Q 67 157 67 120 Q 39 150 15 115 Z")
            p.fill(p.red, "M 185 110 Q 259 1 308 97 Q 298 136 271 112 Q 269 164 247 147 Q 233 143 232 113 Q 199 139 185 110 Z")
            p.step("Twist a mint river through the valley.")
            p.fill(p.gold, "M 0 174 Q 94 222 183 181 Q 251 154 320 173 L 320 320 L 0 320 Z")
            p.fill(p.green, "M 117 197 L 157 188 C 114 233 315 230 229 320 L 71 320 C 273 262 70 245 117 197 Z")
            p.step("Spin swirls inside lollipop trees.")
            for x: CGFloat in [65, 265] {
                p.place(x, x == 65 ? 211 : 170, x == 65 ? 1 : 0.75) {
                    p.ink("M 0 0 L 0 81", 9)
                    p.round(x == 65 ? p.red : p.blue, 0, 0, 46)
                    p.ink("M -42 -17 C -3 -72 58 -2 17 26 C -17 50 -45 -6 -11 -15 Q 12 -23 12 6 Q 2 17 -6 6")
                }
            }
            p.step("Pile gumdrops along the banks.")
            p.fill(p.blue, "M 11 303 C 13 248 81 249 83 303 Z")
            p.fill(p.red, "M 240 298 C 242 233 305 233 309 298 Z")
        },
        world("lantern-woods", "Lantern Woods", 0x8984E4, night) { p in
            p.step("Draw a crescent between distant pines.")
            p.moon(161, 96, 0.87)
            p.pine(118, 202, 0.8)
            p.pine(199, 202, 0.94)
            p.step("Wind a glowing trail down the hill.")
            p.fill(p.blue, "M 0 212 Q 110 192 221 202 L 320 199 L 320 320 L 0 320 Z")
            p.fill(p.light, "M 136 197 L 163 197 C 234 214 94 249 230 320 L 78 320 C 59 239 195 232 136 197 Z")
            p.step("Frame the sky with two bent trunks.")
            p.fill(p.dark, "M 0 0 L 144 0 Q 145 22 45 39 Q 20 166 75 320 L 0 320 Z")
            p.fill(p.dark, "M 320 0 L 249 0 L 270 42 L 180 16 Q 188 55 281 72 Q 301 154 243 320 L 320 320 Z")
            p.step("Hang two round lanterns from branches.")
            for x: CGFloat in [85, 235] {
                p.place(x, x == 85 ? 100 : 130) {
                    p.ink("M 0 -72 L 0 -32 M 0 38 L 0 61")
                    p.round(p.red, 0, 0, 42, 46)
                    p.round(p.gold, 0, 0, 19, 46)
                    p.ink("M -19 -44 L 19 -44 M -19 44 L 19 44", 7)
                }
            }
            p.step("Light the path with fireflies.")
            p.star(90, 215, 18)
            p.star(227, 239, 21)
            p.star(136, 287, 19)
        }
    ]

    // MARK: - Beyond Earth
    private static let space: [Design] = [
        world("orbit-outpost", "Orbit Outpost", 0x413977, cosmos) { p in
            p.step("Wrap a tilted ring around a planet.")
            p.round(p.red, 105, 78, 58)
            p.fill(p.gold, "M 48 69 Q 26 86 31 94 C 43 107 201 46 168 43 L 151 43 L 141 32 Q 188 19 188 43 C 188 77 19 146 12 105 Q 8 85 51 55 Z")
            p.star(226, 49, 19)
            p.star(285, 96, 22)
            p.step("Curve the moon beneath rocky hills.")
            p.fill(p.dark, "M 0 174 L 50 145 L 134 194 L 241 129 L 320 163 L 320 320 L 0 320 Z")
            p.fill(p.blue, "M 0 204 Q 176 163 320 214 L 320 320 L 0 320 Z")
            p.step("Balance an antenna on a narrow tower.")
            p.ink("M 239 70 L 239 139", 6)
            p.fill(p.light, "M 210 214 L 226 119 L 249 119 L 262 214 Z")
            p.round(p.gold, 239, 100, 19)
            p.step("Build a glass dome with a round door.")
            p.fill(p.green, "M 41 221 C 42 100 203 100 211 221 Z")
            p.ink("M 89 219 Q 88 159 126 133 Q 162 151 168 219")
            p.fill(p.light, "M 34 210 L 219 210 L 219 238 L 34 238 Z")
            p.round(p.red, 127, 218, 27)
            p.step("Dimple the ground with oval craters.")
            p.round(p.dark, 239, 271, 57, 21)
            p.round(p.light, 239, 269, 31, 10)
            p.round(p.dark, 66, 279, 36, 16)
        },
        world("skyway-city", "Skyway City", 0xA6A7FB, neon) { p in
            p.step("Draw a bright planet and high clouds.")
            p.round(p.gold, 195, 86, 62)
            p.cloud(92, 63, 0.84)
            p.cloud(261, 93, 0.75)
            p.step("Plant three towers with oval decks.")
            for x: CGFloat in [52, 174, 277] {
                p.place(x, 249, x == 52 ? 1 : (x == 174 ? 0.71 : 0.81)) {
                    p.ink("M 0 -231 L 0 -174", 6)
                    p.fill(p.blue, "M -34 0 L -17 -163 L 17 -163 L 34 0 Z")
                    p.round(p.red, 0, -160, 47, 21)
                    p.ink("M -12 -133 L 12 -133 M -14 -119 L 14 -119")
                }
            }
            p.step("Join the skyline with shorter blocks.")
            p.fill(p.dark, "M 0 191 L 58 191 L 58 152 L 117 152 L 117 238 L 223 238 L 223 176 L 268 176 L 268 202 L 320 202 L 320 320 L 0 320 Z")
            p.windows(98, 166, 1, 1, p.gold)
            p.windows(249, 183, 1, 1, p.green)
            p.step("Loop a sky road around the towers.")
            p.fill(p.green, "M 0 139 C 181 139 -10 286 320 224 L 320 299 C -43 317 164 152 0 163 Z")
            p.ink("M 150 257 Q 197 273 239 264 M 267 262 L 309 258")
            p.step("Float a bubble car above the road.")
            p.round(p.light, 190, 199, 31, 28)
            p.fill(p.red, "M 122 199 L 257 199 Q 238 234 164 232 Z")
            p.round(p.gold, 162, 215, 8)
        },
        world("mars-launch", "Mars Launch", 0x936AC6, cosmos) { p in
            p.step("Draw a distant planet and red cliffs.")
            p.round(p.gold, 61, 64, 40)
            p.fill(p.red, "M 0 139 L 49 117 L 93 164 L 140 178 L 228 157 L 281 94 L 320 78 L 320 320 L 0 320 Z")
            p.star(235, 47, 21)
            p.step("Crisscross the launch tower braces.")
            p.fill(p.dark, "M 57 249 L 57 83 L 119 83 L 119 249 Z")
            p.ink("M 58 83 L 118 150 L 58 217 M 117 83 L 58 150 L 118 217 M 46 83 L 137 83 M 46 151 L 141 151", 6)
            p.step("Point the rocket nose toward space.")
            p.fill(p.blue, "M 159 116 L 124 157 L 124 193 L 178 164 L 232 193 L 232 157 L 200 116 Z")
            p.fill(p.light, "M 148 169 Q 128 63 178 18 Q 230 62 208 169 Z")
            p.fill(p.red, "M 150 62 Q 155 39 178 18 Q 200 37 207 62 Z")
            p.round(p.blue, 178, 103, 20)
            p.step("Shoot a flame down from the rocket.")
            p.fill(p.gold, "M 152 169 L 204 169 L 191 245 L 178 273 L 163 238 Z")
            p.step("Billow smoke across the ground.")
            p.fill(p.light, "M 0 259 Q 5 205 66 221 C 89 175 151 204 145 242 Q 182 200 211 237 C 209 189 285 185 281 241 Q 317 227 320 264 L 320 320 L 0 320 Z")
            p.ink("M 31 295 Q 36 268 72 275 Q 74 242 107 252 M 208 290 Q 230 267 252 281 Q 263 263 280 266")
        },
        world("starlight-lab", "Starlight Lab", 0x5D60AD, night) { p in
            p.step("Sweep a comet past the stars.")
            p.fill(p.green, "M 15 24 Q 111 19 175 71 L 125 64 L 162 90 Q 81 53 15 58 Z")
            p.round(p.gold, 44, 43, 26)
            p.star(85, 111, 21)
            p.star(278, 36, 20)
            p.star(298, 114, 18)
            p.step("Draw two peaks and a steep ridge.")
            p.peak(29, 248, 0.89)
            p.peak(103, 253, 0.81)
            p.fill(p.dark, "M 0 290 L 89 252 L 132 193 L 255 191 L 320 228 L 320 320 L 0 320 Z")
            p.step("Cap the observatory with a dome.")
            p.fill(p.light, "M 128 208 L 128 133 L 267 133 L 267 208 Z")
            p.fill(p.blue, "M 118 138 C 127 45 265 45 276 138 Z")
            p.windows(145, 159, 2, 1, p.green)
            p.windows(219, 159, 2, 1, p.green)
            p.step("Tilt a telescope through the roof.")
            p.fill(p.gold, "M 173 98 L 208 25 L 239 45 L 194 114 Z")
            p.fill(p.red, "M 196 31 L 210 12 L 253 38 L 239 59 Z")
            p.step("Zigzag a path down through the pines.")
            p.fill(p.gold, "M 172 208 L 203 208 L 171 240 L 259 263 L 138 320 L 39 320 L 181 266 L 129 248 Z")
            p.pine(60, 302, 0.84)
            p.pine(286, 309, 0.81)
        },
        world("twin-sun-canyon", "Twin Sun Canyon", 0xFFAD94, cosmos) { p in
            p.step("Pair two suns over a rocky horizon.")
            p.round(p.gold, 96, 88, 59)
            p.round(p.light, 229, 79, 38)
            p.fill(p.red, "M 0 138 L 63 117 L 104 154 L 229 125 L 275 148 L 320 123 L 320 320 L 0 320 Z")
            p.step("Thread a blue river through the canyon.")
            p.fill(p.blue, "M 178 159 L 219 159 C 87 213 233 200 280 320 L 29 320 C 188 269 4 216 178 159 Z")
            p.step("Split the canyon walls into sharp spires.")
            p.fill(p.dark, "M 0 294 L 0 80 L 29 58 L 47 177 L 76 120 L 102 237 Z")
            p.fill(p.dark, "M 320 36 L 302 64 L 285 170 L 248 116 L 215 240 L 320 308 Z")
            p.ink("M 17 106 L 39 208 L 66 172 M 237 225 L 253 160 L 289 223 L 306 145")
            p.step("Shine a wide beam onto the river.")
            p.fill(p.light, "M 130 117 L 192 117 L 234 265 Q 160 296 87 265 Z")
            p.round(p.gold, 160, 260, 58, 12)
            p.step("Top a flying saucer with a glass bubble.")
            p.round(p.green, 161, 98, 45, 50)
            p.round(p.blue, 161, 112, 90, 30)
            for x: CGFloat in [118, 161, 204] { p.round(p.gold, x, 111, 10) }
        }
    ]
}
