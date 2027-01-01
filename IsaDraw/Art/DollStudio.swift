import SwiftUI

enum DollStudio {
    static let designs: [Design] = [
        fizz.draw(.console, .buns, .hoodie, .kick, .wink, -5),
        mango.draw(.camera, .bob, .overalls, .stride, .peek, 4, flip: true),
        pool.draw(.headphones, .waves, .varsity, .dance, .grin, 5),
        disco.draw(.microphone, .puffs, .frills, .split, .song, -4),
        guava.draw(.skateboard, .cap, .jersey, .ride, .peek, 6, flip: true),
        jam.draw(.guitar, .quiff, .jacket, .split, .wink, -7),
        breeze.draw(.keytar, .tails, .sailor, .stride, .grin, 3, flip: true),
        cocoa.draw(.boombox, .braids, .jersey, .dance, .song, -4),
        mint.draw(.violin, .bow, .party, .kick, .peek, 6),
        sorbet.draw(.tambourine, .pony, .sailor, .dance, .wink, -6, flip: true),

        honey.draw(.drum, .cap, .jacket, .stride, .grin, 3),
        lagoon.draw(.maracas, .puffs, .party, .dance, .wink, -4),
        peach.draw(.trumpet, .quiff, .overalls, .split, .song, 4, flip: true),
        grape.draw(.dj, .beanie, .varsity, .split, .grin, -3),
        leaf.draw(.accordion, .bob, .frills, .kick, .song, -7),
        lilac.draw(.tablet, .pony, .jacket, .stride, .grin, 4),
        mango.draw(.robot, .buns, .jersey, .dance, .peek, -5, flip: true),
        jam.draw(.telescope, .braids, .hoodie, .split, .wink, 4),
        mint.draw(.binoculars, .cap, .overalls, .kick, .grin, -4),
        fizz.draw(.drone, .quiff, .varsity, .stride, .peek, 5),

        pool.draw(.laptop, .bow, .frills, .split, .wink, 4, flip: true),
        honey.draw(.scooter, .tails, .hoodie, .ride, .grin, -3),
        guava.draw(.skates, .beanie, .party, .ride, .song, -5, flip: true),
        disco.draw(.yoyo, .braids, .jersey, .kick, .grin, 4),
        lilac.draw(.wand, .waves, .party, .kick, .wink, -6),
        breeze.draw(.bubbles, .bob, .sailor, .stride, .peek, 4, flip: true),
        cocoa.draw(.kite, .beanie, .hoodie, .kick, .grin, -7),
        leaf.draw(.radio, .tails, .jacket, .dance, .peek, 4),
        grape.draw(.phone, .puffs, .overalls, .stride, .wink, -6, flip: true),
        sorbet.draw(.goggles, .buns, .varsity, .split, .grin, 6),

        peach.draw(.camcorder, .pony, .jersey, .dance, .peek, -5),
        pool.draw(.turntable, .cap, .sailor, .split, .song, 4, flip: true),
        cocoa.draw(.fan, .bow, .sailor, .kick, .grin, -7),
        mango.draw(.lantern, .waves, .jacket, .stride, .peek, -7, flip: true),
        jam.draw(.rocket, .beanie, .overalls, .split, .grin, -4),
        leaf.draw(.plane, .quiff, .jersey, .kick, .wink, -6, flip: true),
        fizz.draw(.clock, .tails, .frills, .dance, .song, -5),
        lagoon.draw(.pinball, .bob, .varsity, .stride, .grin, 5),
        mint.draw(.flashlight, .braids, .party, .split, .peek, -5, flip: true),
        honey.draw(.projector, .pony, .hoodie, .kick, .wink, 4)
    ]

    private enum Gear: String {
        case console, camera, headphones, microphone, skateboard, guitar, keytar, boombox, violin, tambourine
        case drum, maracas, trumpet, dj, accordion, tablet, robot, telescope, binoculars, drone
        case laptop, scooter, skates, yoyo, wand, bubbles, kite, radio, phone, goggles
        case camcorder, turntable, fan, lantern, rocket, plane, clock, pinball, flashlight, projector
    }
    private enum Grip { case front, right, palm, pair, play, free, head }
    private enum Mood { case peek, wink, grin, song }
    private enum Stance { case kick, dance, stride, split, ride }
    private enum Hair: String {
        case buns = "Twist two buns above the parted fringe."
        case bob = "Draw straight bangs and curl the bob in."
        case waves = "Sweep long waves behind the shoulders."
        case puffs = "Loop two cloud puffs with bumpy edges."
        case cap = "Add short locks and a cap with a wide bill."
        case quiff = "Flick the short hair up into three points."
        case tails = "Tie two high tails with curling tips."
        case braids = "Stack little loops for two long braids."
        case bow = "Round the hair and tie a big bow on top."
        case pony = "Swing a high ponytail out to one side."
        case beanie = "Pull a pompom hat over the bangs."
    }
    private enum Outfit: String {
        case hoodie = "Draw sleeves, a hood and a pouch pocket."
        case overalls = "Draw sleeves and two straps on the overalls."
        case varsity = "Draw the arms and zip a sporty jacket."
        case frills = "Add sleeves and a wavy layered skirt."
        case jersey = "Add arms and stripes to a roomy jersey."
        case jacket = "Fold two lapels on a long coat. Add arms."
        case sailor = "Draw arms and a V collar on a flared dress."
        case party = "Add arms, a sash and a pleated skirt."
    }

    // Palettes in order: paper, complexion, hair, fabric, contrast, jewelry, light.
    private static let fizz = Artist(0xFFD8EE, 0xFFD3AC, 0x433069, 0xFF4886, 0x33DDC6, 0xFFCC39, 0xFFF2CD)
    private static let mango = Artist(0xC4F5EF, 0xAF6346, 0x483154, 0xFFAC18, 0xF54978, 0x5FCEFA, 0xFFF3D5)
    private static let pool = Artist(0xE2D9FF, 0xF5AA76, 0x2479AC, 0x7C4AF7, 0x39E9DB, 0xFFCF2E, 0xE8FAFF)
    private static let disco = Artist(0xFFEC9D, 0x8B493C, 0x492F67, 0xEC468C, 0x6B57ED, 0x5DF1CD, 0xFFF2D3)
    private static let guava = Artist(0xCFE6FF, 0xE59266, 0x992B56, 0x12B3AE, 0xFF635B, 0xFDDD34, 0xFFF2E5)
    private static let jam = Artist(0xFFCEE4, 0xF4B387, 0xAD3072, 0x6152CF, 0xFF435F, 0xFFC627, 0xFFEACD)
    private static let breeze = Artist(0xFFF1B6, 0xFFCEAD, 0x7243B2, 0x34C7EA, 0xFF61A3, 0xFFD63B, 0xE6FFFD)
    private static let cocoa = Artist(0xBDFAEB, 0x975139, 0x392239, 0xFF7745, 0x6357F3, 0xFFCF36, 0xFFF6D6)
    private static let mint = Artist(0xFFD6D1, 0xC77850, 0x124F68, 0x2CD6AA, 0xFB5865, 0xFFC735, 0xEEFFDE)
    private static let sorbet = Artist(0xDAEAFF, 0xFFC6A1, 0xFF854E, 0xFF5393, 0x4775EE, 0xFFDE46, 0xFFF0EA)
    private static let honey = Artist(0xFFE2C1, 0xBC6A49, 0x562D43, 0xFCCA30, 0x3271D8, 0xFF556C, 0xFFFAE3)
    private static let lagoon = Artist(0xDFD6FF, 0x804335, 0x39244F, 0x00C2CC, 0xF94987, 0xFFD13E, 0xE5F8FF)
    private static let peach = Artist(0xDBF7DD, 0xF19F77, 0x6D3E76, 0xFF6052, 0x25B5DB, 0xFCDC4F, 0xFFF7D6)
    private static let grape = Artist(0xFFD7F3, 0xD78A57, 0x332D63, 0x9158EF, 0xFF5475, 0x80F499, 0xFBEBFF)
    private static let leaf = Artist(0xFFEDB6, 0xFFD1AB, 0x903A36, 0x0AB79A, 0xED4076, 0xFFB92B, 0xFFF6D7)
    private static let lilac = Artist(0xC9EEFD, 0x6E3932, 0x663DA1, 0xFF6D96, 0x915EF6, 0xFFD85D, 0xFEECF7)

    // Move whole layers together so outlines, highlights and hit regions stay aligned.
    private static func turn(_ parts: [Part], _ degrees: CGFloat, _ x: CGFloat, _ y: CGFloat) -> [Part] {
        let t = CGAffineTransform(translationX: x, y: y).rotated(by: degrees * .pi / 180).translatedBy(x: -x, y: -y)
        return move(parts, t)
    }

    private static func mirror(_ parts: [Part]) -> [Part] {
        move(parts, CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: 320, ty: 0))
    }

    private static func move(_ parts: [Part], _ transform: CGAffineTransform) -> [Part] {
        parts.map { Part(step: $0.step, path: $0.path.applying(transform), kind: $0.kind,
                         color: $0.color, weight: $0.weight, region: $0.region) }
    }

    private static func both(_ parts: [Part]) -> [Part] { parts + mirror(parts) }

    private static func star(_ step: Int, _ color: Int, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat) -> Part {
        let shape = curve("M 0 -10 L 3 -4 L 10 -3 L 5 2 L 6 9 L 0 6 L -6 9 L -5 2 L -10 -3 L -3 -4 Z")
        let t = CGAffineTransform(translationX: x, y: y).scaledBy(x: r / 10, y: r / 10)
        return Part(step: step, path: shape.applying(t), kind: .patch, color: color, weight: 3.5)
    }

    private struct Artist {
        let paper, skin, hair, main, pop, gold, light: Int

        init(_ paper: Int, _ skin: Int, _ hair: Int, _ main: Int, _ pop: Int, _ gold: Int, _ light: Int) {
            self.paper = paper; self.skin = skin; self.hair = hair; self.main = main
            self.pop = pop; self.gold = gold; self.light = light
        }

        func draw(_ gear: Gear, _ style: Hair, _ look: Outfit, _ pose: Stance, _ mood: Mood,
                  _ tilt: CGFloat, flip: Bool = false) -> Design {
            let item = accessory(gear)
            let head = portrait(style, mood)
            let legs = shoes(pose, high: look == .jersey || look == .hoodie || look == .party)
            let arms = sleeves(item.grip, pose)
            var parts = turn(head.back, tilt, 160, 164)
            parts += legs + arms.back + clothes(look)
            parts += turn(head.face, tilt, 160, 164)
            parts += arms.front
            parts += item.grip == .head ? turn(item.art, tilt, 160, 164) : item.art
            parts += hands(item.grip)
            parts += [twinkle(6, 26, 52, 13, gold), twinkle(6, 48, 23, 8, light)]
            let steps = ["Round the cheeks and add two little ears.", style.rawValue,
                         mood == .wink ? "Add one shiny eye, a wink and a smile." : "Draw big oval eyes, lashes and a tiny mouth.",
                         pose == .kick ? "Kick one leg out. Add chunky sneakers." : "Draw two legs and sneakers with thick soles.",
                         look.rawValue, item.hint]
            return Design(id: "dolls-\(gear.rawValue)", title: item.title, topic: .dolls, paper: paper,
                          palette: [skin, hair, main, pop, gold, light], steps: steps,
                          parts: flip ? mirror(parts) : parts, showConstruction: true)
        }

        private func portrait(_ style: Hair, _ mood: Mood) -> (back: [Part], face: [Part]) {
            var back: [Part] = []
            var fringe: [Part] = []
            let part = patch(2, hair, "M 84 118 C 65 62 105 29 160 31 C 215 29 255 62 236 118 Q 222 110 218 85 Q 182 83 160 57 Q 138 83 102 85 Q 98 110 84 118 Z", 5)
            let sweep = patch(2, hair, "M 83 116 C 69 70 93 29 159 30 Q 237 27 239 105 L 226 119 Q 224 80 201 62 Q 170 93 102 90 L 93 119 Z", 5)
            let bangs = patch(2, hair, "M 83 108 C 65 59 110 27 160 30 C 210 27 255 59 237 108 L 221 103 L 215 82 L 169 82 L 161 67 L 156 82 L 105 82 L 99 103 Z", 5)
            switch style {
            case .buns:
                back = both([oval(2, hair, 92, 48, 34, 33, 5),
                             line(2, "M 64 66 Q 64 37 97 33 Q 111 33 118 46", 4),
                             patch(2, pop, "M 76 81 Q 85 48 121 44 L 129 62 L 93 92 Z", 4)])
                fringe = [part, line(2, "M 160 33 L 160 55 M 110 64 Q 132 62 143 46", 3.5),
                          star(2, gold, 102, 74, 14), star(2, main, 217, 74, 11)]
            case .bob:
                back = [patch(2, hair, "M 75 110 Q 70 35 159 33 Q 250 35 245 110 L 254 163 Q 224 188 160 181 Q 96 188 66 163 Z", 5)]
                fringe = [bangs, line(2, "M 131 80 L 133 65 M 191 80 L 189 65", 3),
                          patch(2, pop, "M 94 71 Q 88 64 95 59 L 116 47 Q 127 45 124 56 L 103 72 Q 98 76 94 71 Z", 4)]
            case .waves:
                back = [patch(2, hair, "M 160 34 Q 68 29 73 106 C 82 150 40 136 52 178 Q 57 196 80 195 C 73 225 122 225 160 193 C 210 225 254 216 242 189 Q 278 189 263 151 C 226 130 284 37 160 34 Z", 5),
                        line(2, "M 92 134 Q 94 168 70 171 M 233 145 Q 227 166 248 171", 4)]
                fringe = [sweep, patch(2, pop, "M 97 71 Q 156 75 192 37 Q 160 53 130 50 Q 109 55 97 71 Z", 3.5),
                          star(2, gold, 211, 59, 15)]
            case .puffs:
                back = both([patch(2, hair, "M 66 47 C 50 21 93 4 105 24 C 136 6 155 45 132 59 C 148 87 111 106 98 88 C 78 114 44 87 60 71 Q 40 60 66 47 Z", 5),
                             oval(2, main, 106, 64, 15, 23, 4)])
                fringe = [patch(2, hair, "M 86 119 Q 66 100 80 80 Q 69 57 102 49 Q 103 27 135 36 Q 159 10 184 35 Q 215 25 218 49 Q 250 57 240 80 Q 254 100 234 119 L 220 92 Q 194 93 192 73 Q 161 92 148 70 Q 122 94 103 84 Z", 5),
                          line(2, "M 129 58 Q 136 45 149 50 M 173 51 Q 183 49 186 58", 3.5),
                          star(2, gold, 98, 68, 13)]
            case .cap:
                back = [patch(2, hair, "M 87 71 Q 160 2 234 71 L 251 137 L 233 134 L 247 160 Q 212 181 160 163 Q 108 181 73 160 L 87 134 L 69 137 Z", 5)]
                fringe = [part, oval(2, pop, 157, 26, 10, 7, 4),
                          patch(2, main, "M 78 91 Q 77 30 157 27 Q 236 27 243 86 Q 158 59 78 91 Z", 5),
                          line(2, "M 157 28 Q 182 37 187 68", 3),
                          patch(2, pop, "M 61 85 Q 105 52 210 73 Q 196 93 75 98 Q 43 97 61 85 Z", 5),
                          star(2, gold, 135, 49, 13)]
            case .quiff:
                fringe = [patch(2, hair, "M 91 120 Q 62 98 83 66 L 65 63 Q 84 41 117 43 Q 122 26 147 17 L 149 32 Q 187 5 224 26 L 203 36 Q 264 50 233 116 L 216 104 L 204 64 Q 162 89 116 87 L 123 75 Q 102 81 91 120 Z", 5),
                          patch(2, pop, "M 111 67 Q 130 49 170 46 L 161 56 L 191 49 Q 158 72 139 71 L 144 61 Z", 3.5),
                          line(2, "M 218 68 L 231 63 M 222 81 L 237 75", 3)]
            case .tails:
                back = both([patch(2, hair, "M 114 59 C 78 22 42 46 48 108 Q 53 138 32 148 Q 85 183 97 101 L 116 82 Z", 5),
                             line(2, "M 66 136 Q 69 120 67 95 Q 66 77 80 70", 4),
                             oval(2, pop, 92, 65, 14, 21, 4)])
                fringe = [part, patch(2, hair, "M 125 46 Q 137 72 170 80 Q 164 62 175 51 Q 152 39 125 46 Z", 4),
                          line(2, "M 198 47 Q 204 60 221 65", 3)]
            case .braids:
                back = both([patch(2, hair, "M 102 91 Q 67 100 78 133 Q 53 142 68 160 Q 48 174 68 189 L 56 211 Q 72 223 85 207 L 80 188 Q 96 182 87 164 Q 106 153 94 135 Z", 5),
                             line(2, "M 69 160 L 87 164 M 78 133 L 95 141", 4),
                             oval(2, pop, 74, 190, 11, 6, 4)])
                fringe = [part, line(2, "M 160 33 L 160 56 M 137 34 Q 123 61 86 71 M 183 34 Q 197 61 234 71", 4),
                          oval(2, gold, 102, 78, 10, 10, 4), oval(2, gold, 218, 78, 10, 10, 4)]
            case .bow:
                back = [oval(2, hair, 160, 97, 90, 75, 5)]
                fringe = [sweep, patch(2, main, "M 155 47 Q 98 -9 106 62 Q 114 80 157 56 Q 199 81 206 57 Q 211 -6 155 47 Z", 5),
                          line(2, "M 128 46 L 147 52 M 168 51 L 184 44", 3.5), oval(2, gold, 156, 51, 13, 12, 4)]
            case .pony:
                back = [patch(2, hair, "M 161 46 C 120 -12 47 15 55 80 Q 57 110 31 105 C 46 145 100 127 101 81 Q 105 62 146 77 Z", 5),
                        line(2, "M 61 109 Q 76 98 75 73 Q 77 40 110 41", 4), oval(2, main, 128, 42, 18, 19, 4)]
                fringe = [sweep, line(2, "M 115 69 Q 162 64 181 44", 4),
                          patch(2, gold, "M 205 66 L 213 47 L 227 56 L 218 79 Z", 4)]
            case .beanie:
                fringe = [bangs, oval(2, pop, 159, 27, 18, 17, 5),
                          patch(2, main, "M 80 72 Q 81 29 159 31 Q 232 26 240 72 Z", 5),
                          patch(2, pop, "M 79 90 Q 66 71 81 62 Q 158 44 239 60 Q 254 73 241 88 Q 158 70 79 90 Z", 5),
                          line(2, "M 106 61 L 109 80 M 122 58 L 124 78 M 138 57 L 139 77", 3.5),
                          star(2, gold, 208, 68, 13)]
            }
            var face = both([oval(1, skin, 87, 124, 13, 15, 5), oval(3, gold, 83, 141, 6, 7, 3.5)])
            face.append(patch(1, skin, "M 87 110 C 87 15 233 15 233 110 Q 239 175 160 177 Q 81 175 87 110 Z", 5))
            face += fringe
            face += both([spot(0xF57D80, 109, 143, 10, 5), line(3, "M 111 96 Q 121 89 132 94", 3)])
            func eye(_ x: CGFloat) -> [Part] {
                [oval(3, snow, 125, 120, 21, 21, 4), oval(3, pop, x, 119, 15, 18, 3),
                 dot(3, x, 116, 12, 13), dot(3, x - 6, 111, 5.5, nil, snow),
                 dot(3, x + 6, 121, 3, nil, snow), line(3, "M 100 104 L 106 111 M 107 99 L 111 104", 4)]
            }
            face += mood == .wink ? [line(3, "M 104 126 Q 122 106 140 126 M 101 114 L 111 120 M 109 109 L 116 117", 5)] : eye(mood == .peek ? 130 : 126)
            face += mirror(eye(mood == .peek ? 121 : 126))
            switch mood {
            case .song: face.append(oval(3, main, 160, 152, 8, 9, 3.5))
            case .grin: face.append(patch(3, main, "M 148 148 Q 160 151 172 148 Q 160 174 148 148 Z", 3.5))
            default: face.append(line(3, "M 150 149 Q 159 160 170 148", 4))
            }
            return (back, face)
        }

        private func shoes(_ pose: Stance, high: Bool) -> [Part] {
            var leg = [patch(4, pop, "M 128 224 L 154 224 L 151 279 L 128 279 Z", 5),
                       patch(4, light, "M 128 247 Q 142 252 153 247 L 152 277 L 128 277 Z", 4),
                       line(4, "M 129 256 Q 140 260 152 256", 3)]
            if high {
                leg.append(patch(4, main, "M 125 262 L 153 262 L 156 291 L 103 291 Q 101 273 124 272 Z", 5))
                leg.append(oval(4, gold, 144, 274, 6, 6, 3))
            } else {
                leg.append(patch(4, main, "M 103 291 Q 100 274 117 273 Q 122 264 130 269 Q 140 275 153 269 L 156 291 Z", 5))
                leg.append(line(4, "M 134 276 L 129 284 M 124 273 L 119 281", 3))
            }
            leg.append(patch(4, light, "M 102 284 L 156 284 Q 159 293 153 295 L 106 295 Q 99 293 102 284 Z", 4))
            let angles: (CGFloat, CGFloat)
            switch pose {
            case .kick: angles = (43, 0)
            case .dance: angles = (8, 32)
            case .stride: angles = (-10, 23)
            case .split: angles = (17, 17)
            case .ride: angles = (0, 0)
            }
            let left = turn(leg, angles.0, 142, 225)
            let right = turn(leg, angles.1, 142, 225)
            return left + mirror(right)
        }

        private func clothes(_ look: Outfit) -> [Part] {
            let top = patch(5, main, "M 147 166 L 129 177 L 124 232 Q 160 241 196 232 L 191 177 L 173 166 Z", 5)
            let skirt = patch(5, pop, "M 132 210 L 188 210 L 208 239 Q 160 253 112 239 Z", 5)
            switch look {
            case .hoodie:
                return [top, patch(5, pop, "M 160 190 Q 114 183 122 162 Q 160 152 198 162 Q 206 183 160 190 Z", 4),
                        line(5, "M 151 187 L 150 201 M 169 187 L 170 201", 3.5),
                        patch(5, gold, "M 143 207 L 177 207 L 185 223 Q 160 230 135 223 Z", 4)]
            case .overalls:
                return [top, patch(5, pop, "M 131 176 L 144 176 L 144 194 L 176 194 L 176 176 L 189 176 L 196 237 Q 160 244 124 237 Z", 4),
                        oval(5, gold, 138, 192, 5, 5, 3), oval(5, gold, 182, 192, 5, 5, 3),
                        patch(5, main, "M 145 206 L 175 206 L 175 220 L 160 227 L 145 220 Z", 4)]
            case .varsity:
                return [top, line(5, "M 160 176 L 160 230", 4), star(5, gold, 177, 196, 11),
                        patch(5, pop, "M 125 220 Q 160 227 195 220 L 196 232 Q 160 241 124 232 Z", 4),
                        line(5, "M 133 210 L 144 203", 4)]
            case .frills:
                return [top, patch(5, pop, "M 132 209 L 188 209 L 209 241 Q 198 253 185 243 Q 173 255 160 244 Q 147 255 135 243 Q 122 253 111 241 Z", 5),
                        patch(5, main, "M 134 201 L 186 201 L 202 225 Q 191 236 179 226 Q 160 238 141 226 Q 129 236 118 225 Z", 4),
                        patch(5, gold, "M 133 196 L 187 196 L 189 207 L 131 207 Z", 4)]
            case .jersey:
                return [patch(5, main, "M 145 166 L 127 176 L 118 233 Q 160 244 202 233 L 193 176 L 175 166 Z", 5),
                        patch(5, light, "M 121 213 Q 160 223 199 213 L 200 225 Q 160 235 120 225 Z", 4),
                        patch(5, gold, "M 157 179 L 175 179 L 164 192 L 174 192 L 150 214 L 156 199 L 145 199 Z", 3.5)]
            case .jacket:
                return [patch(5, main, "M 146 166 L 130 178 L 114 242 L 151 244 L 160 229 L 169 244 L 206 242 L 190 178 L 174 166 Z", 5),
                        patch(5, light, "M 134 175 L 160 208 L 186 175 Z", 4),
                        patch(5, pop, "M 131 178 L 142 171 L 160 208 L 133 194 L 140 187 Z", 4),
                        patch(5, pop, "M 189 178 L 178 171 L 160 208 L 187 194 L 180 187 Z", 4),
                        oval(5, gold, 160, 219, 6, 6, 3)]
            case .sailor:
                return [top, skirt, patch(5, light, "M 127 177 L 160 204 L 193 177 L 180 170 L 160 187 L 140 170 Z", 4),
                        oval(5, gold, 160, 204, 8, 8, 3.5), line(5, "M 120 231 Q 160 242 200 231", 4)]
            case .party:
                return [top, skirt, line(5, "M 134 242 L 144 216 M 160 244 L 160 216 M 186 242 L 176 216", 3.5),
                        patch(5, gold, "M 129 202 Q 160 210 191 202 L 193 214 Q 160 223 127 214 Z", 4),
                        star(5, light, 137, 210, 12)]
            }
        }

        private func sleeves(_ grip: Grip, _ pose: Stance) -> (back: [Part], front: [Part]) {
            let long = [patch(5, pop, "M 138 177 Q 125 166 113 184 Q 98 202 83 199 L 84 219 Q 111 230 138 200 Z", 5)]
            let bent = [patch(5, pop, "M 136 177 Q 116 171 101 197 Q 84 221 116 224 L 125 205 L 135 196 Z", 5)]
            if grip == .front {
                return (both([patch(5, pop, "M 135 176 Q 110 167 91 202 Q 79 229 111 226 L 136 193 Z", 5)]), [])
            }
            if grip == .pair { return (both(long), []) }
            if grip == .play { return (bent + mirror(long), []) }
            let hand: [Part]
            let arm: [Part]
            switch pose {
            case .ride, .kick:
                arm = long
                hand = [patch(5, skin, "M 89 202 L 81 195 Q 72 187 70 199 Q 52 196 56 210 Q 62 222 89 216 Z", 4)]
            case .split, .stride:
                arm = bent
                hand = [oval(5, skin, 119, 216, 12, 11, 4), line(5, "M 116 211 L 112 215", 3)]
            case .dance:
                arm = [patch(5, pop, "M 135 178 Q 113 189 93 164 L 74 179 Q 106 226 137 197 Z", 5)]
                hand = [patch(5, skin, "M 91 169 Q 95 150 85 154 L 81 158 Q 68 135 60 147 Q 52 159 79 181 Z", 4)]
            }
            if grip == .free || grip == .head {
                return (arm + mirror(long), hand + [oval(5, skin, 240, 208, 13, 11, 4)])
            }
            return (arm + mirror(long), hand)
        }

        private func hands(_ grip: Grip) -> [Part] {
            let fist = [oval(6, skin, 83, 211, 12, 11, 4), line(6, "M 84 205 L 90 209", 3)]
            switch grip {
            case .right: return mirror(fist)
            case .pair: return both(fist)
            case .front: return both([oval(6, skin, 112, 218, 11, 13, 4), line(6, "M 114 215 L 120 211", 3)])
            case .play: return [oval(6, skin, 230, 199, 12, 11, 4), oval(6, skin, 126, 223, 13, 11, 4)]
            case .palm: return [patch(6, skin, "M 228 200 Q 230 188 238 201 L 258 201 Q 270 216 235 218 Q 223 218 228 200 Z", 4)]
            case .free, .head: return []
            }
        }

        private func panel(_ color: Int, _ x: CGFloat, _ y: CGFloat, _ w: CGFloat, _ h: CGFloat, _ radius: CGFloat = 6) -> Part {
            let rect = CGRect(x: x, y: y, width: w, height: h)
            return Part(step: 6, path: Path(roundedRect: rect, cornerRadius: radius), kind: .patch, color: color, weight: 4)
        }

        private func accessory(_ gear: Gear) -> (title: String, hint: String, grip: Grip, art: [Part]) {
            switch gear {
            case .console:
                return ("Pixel Game Console", "Frame the game screen. Add buttons and a pad.", .front, [
                    panel(main, 97, 185, 126, 54, 15), panel(light, 131, 192, 58, 39),
                    star(6, gold, 160, 211, 13), line(6, "M 108 202 L 123 202 M 116 195 L 116 209", 4),
                    oval(6, pop, 201, 202, 5, 5, 3), oval(6, gold, 213, 197, 4, 4, 3)])
            case .camera:
                return ("Flash Camera", "Box in a camera with a flash and round lens.", .front, [
                    panel(gold, 168, 177, 24, 19), panel(pop, 108, 187, 104, 57, 10),
                    panel(light, 117, 192, 18, 12, 3), oval(6, gold, 163, 215, 23, 23, 4),
                    oval(6, hair, 163, 215, 15, 15, 4), dot(6, 158, 211, 5, nil, snow),
                    twinkle(6, 215, 172, 12, light)])
            case .headphones:
                let band = patch(6, main, "M 56 113 C 47 -22 273 -22 264 113 L 246 113 C 250 0 70 0 74 113 Z", 5)
                let cup = [panel(pop, 55, 87, 41, 63, 18), oval(6, main, 68, 118, 23, 27, 4), star(6, gold, 68, 118, 15)]
                return ("Star Headphones", "Arch the band and add two star ear cups.", .head, [band] + both(cup))
            case .microphone:
                return ("Pop Microphone", "Give the microphone a round mesh top.", .right, [
                    patch(6, main, "M 215 240 L 242 174 L 267 190 L 232 248 Z", 4),
                    oval(6, gold, 264, 161, 27, 27, 5),
                    line(6, "M 244 147 L 275 166 M 239 159 L 265 176 M 264 139 L 246 166 M 274 144 L 256 174", 3),
                    line(6, "M 262 82 L 262 104 M 278 110 L 296 95 M 288 124 L 303 121", 4)])
            case .skateboard:
                let deck = patch(6, pop, "M 49 286 Q 52 280 66 288 Q 75 295 114 295 L 206 295 Q 245 295 254 288 Q 268 280 271 286 Q 266 305 219 305 L 101 305 Q 54 305 49 286 Z", 4)
                return ("Bolt Skateboard", "Curl the skateboard ends. Add two wheels.", .free,
                        both([oval(6, gold, 99, 306, 9, 9, 4), line(6, "M 48 259 L 82 259 M 34 272 L 63 272", 4)]) + [deck])
            case .guitar:
                return ("Cherry Guitar", "Shape a curvy guitar with a long fretboard.", .play, [
                    patch(6, pop, "M 178 206 L 263 170 L 273 185 L 185 225 Z", 4),
                    patch(6, gold, "M 248 171 L 278 151 Q 302 151 289 178 L 259 188 Z", 4),
                    patch(6, main, "M 149 199 C 171 169 213 186 199 205 Q 184 216 201 219 C 205 247 169 235 161 247 C 137 277 72 249 88 213 Q 98 184 149 199 Z", 5),
                    oval(6, hair, 160, 221, 15, 15, 4), line(6, "M 116 235 L 223 194", 3), star(6, gold, 111, 240, 10)])
            case .keytar:
                return ("Cloud Keytar", "Slant the keytar. Divide its piano keys.", .play, [
                    patch(6, pop, "M 87 209 L 203 176 L 213 191 L 269 171 L 275 191 L 209 215 L 205 230 L 103 259 Z", 5),
                    patch(6, light, "M 109 217 L 193 192 L 200 220 L 116 246 Z", 4),
                    line(6, "M 142 208 L 149 234 M 158 203 L 165 229 M 174 199 L 181 225", 3),
                    line(6, "M 150 207 L 153 218 M 166 202 L 169 213 M 183 197 L 186 208", 6),
                    star(6, gold, 259, 185, 10)])
            case .boombox:
                let base = [panel(pop, 128, 178, 64, 34, 8), panel(light, 138, 187, 44, 13), panel(main, 92, 192, 136, 58, 11)]
                let speakers = both([oval(6, hair, 129, 222, 19, 19, 4), oval(6, gold, 129, 222, 10, 10, 3)])
                return ("Party Boombox", "Box in two speakers and a carry handle.", .front, base + speakers + [line(6, "M 160 209 L 160 224 M 154 235 L 166 235", 4)])
            case .violin:
                return ("Velvet Violin", "Pinch the violin waist. Cross it with a bow.", .play, [
                    patch(6, main, "M 101 201 Q 121 184 138 201 Q 151 211 159 198 C 174 167 222 187 207 212 Q 198 226 179 226 Q 147 214 149 236 C 130 271 72 233 101 201 Z", 5),
                    patch(6, hair, "M 156 211 L 261 181 L 267 192 L 159 222 Z", 4),
                    oval(6, gold, 266, 185, 11, 12, 4), line(6, "M 106 229 L 165 215 M 138 184 L 156 259", 5)])
            case .tambourine:
                let bells = [oval(6, gold, 258, 133, 10, 7, 3), oval(6, gold, 292, 168, 7, 10, 3),
                             oval(6, gold, 258, 203, 10, 7, 3), oval(6, gold, 224, 168, 7, 10, 3)]
                return ("Sun Tambourine", "Ring the tambourine with four jingles.", .right, [
                    oval(6, main, 258, 168, 40, 40, 5), oval(6, light, 258, 168, 26, 26, 4), star(6, pop, 258, 168, 17)] + bells)
            case .drum:
                return ("Candy Drum", "Curve the drum rim. Zigzag across the side.", .front, [
                    patch(6, pop, "M 106 202 L 214 202 L 210 238 Q 160 258 110 238 Z", 5),
                    line(6, "M 125 213 L 136 243 L 160 216 L 184 243 L 195 213", 4),
                    oval(6, light, 160, 202, 54, 15, 4)] + both([line(6, "M 105 170 L 147 201", 5), oval(6, gold, 105, 170, 7, 7, 3)]))
            case .maracas:
                return ("Rhythm Maracas", "Draw two egg shakers with striped bands.", .pair, both([
                    patch(6, gold, "M 59 182 L 69 177 L 100 232 L 87 237 Z", 4),
                    oval(6, pop, 53, 161, 23, 30, 5),
                    patch(6, main, "M 30 157 Q 53 160 69 140 L 76 156 Q 58 176 32 173 Z", 4)]))
            case .trumpet:
                return ("Jazz Trumpet", "Flare the bell and add three trumpet valves.", .play, [
                    panel(gold, 94, 200, 125, 37, 17), panel(light, 106, 210, 99, 16, 8),
                    patch(6, gold, "M 87 189 L 209 189 Q 246 189 259 157 L 263 227 Q 239 203 209 203 L 87 203 Z", 4),
                    oval(6, main, 263, 192, 13, 35, 4), line(6, "M 145 180 L 145 222 M 159 180 L 159 222 M 173 180 L 173 222", 5)])
            case .dj:
                let platter = [oval(6, hair, 134, 220, 21, 21, 4), oval(6, gold, 134, 220, 10, 10, 3)]
                return ("Neon DJ Deck", "Add two round decks and a slide control.", .front, [
                    panel(main, 93, 188, 134, 61, 10), line(6, "M 160 203 L 160 236 M 154 211 L 166 211", 4)] + both(platter))
            case .accordion:
                return ("Picnic Accordion", "Fold the bellows and stripe the keys.", .front, [
                    panel(gold, 96, 188, 128, 59, 9), panel(pop, 132, 188, 54, 59),
                    line(6, "M 143 191 L 143 245 M 154 191 L 154 245 M 165 191 L 165 245 M 176 191 L 176 245", 4),
                    panel(light, 189, 190, 25, 55), line(6, "M 190 202 L 211 202 M 190 214 L 211 214 M 190 226 L 211 226 M 190 237 L 211 237", 3),
                    dot(6, 117, 199, 4), dot(6, 117, 237, 4)])
            case .tablet:
                return ("Drawing Tablet", "Round the screen corners and sketch a pen.", .front, [
                    panel(hair, 105, 181, 110, 75, 12), panel(light, 115, 190, 90, 53),
                    line(6, "M 128 226 Q 151 190 150 215 Q 150 236 173 217", 4),
                    patch(6, gold, "M 171 220 L 176 204 L 216 163 L 227 174 L 185 214 Z", 4)])
            case .robot:
                return ("Pocket Robot", "Stack a boxy robot with a ball antenna.", .palm, [
                    line(6, "M 258 104 L 258 133 M 215 160 L 215 179 L 283 179 L 287 166", 5),
                    oval(6, gold, 258, 105, 8, 8, 4), panel(main, 227, 155, 44, 47, 10),
                    panel(pop, 218, 124, 62, 42, 12), dot(6, 235, 143, 5), dot(6, 263, 143, 5),
                    line(6, "M 242 153 Q 249 158 256 153", 3), star(6, gold, 249, 183, 11)])
            case .telescope:
                return ("Star Telescope", "Widen the telescope tube toward the lens.", .right, [
                    panel(pop, 229, 178, 15, 58), patch(6, gold, "M 189 185 L 232 159 L 248 191 L 196 203 Z", 4),
                    patch(6, main, "M 219 154 L 278 123 L 299 174 L 235 190 Z", 5),
                    oval(6, light, 289, 149, 12, 27, 4), star(6, gold, 252, 158, 12), twinkle(6, 288, 81, 13, light)])
            case .binoculars:
                let lens = [patch(6, pop, "M 100 218 L 116 183 L 143 183 L 156 218 Z", 4),
                            oval(6, gold, 128, 222, 28, 26, 4), oval(6, hair, 128, 222, 18, 17, 4), dot(6, 134, 216, 6, nil, snow)]
                return ("Trail Binoculars", "Pair the binocular tubes and circle each lens.", .front,
                        [panel(main, 120, 194, 80, 29)] + both(lens))
            case .drone:
                return ("Wing Drone", "Draw two propellers and a camera pod.", .palm, [
                    line(6, "M 242 128 L 242 147 L 286 147 L 286 128", 6),
                    oval(6, main, 242, 127, 17, 7, 4), oval(6, main, 286, 127, 17, 7, 4),
                    panel(pop, 220, 145, 84, 31, 15), panel(gold, 235, 164, 44, 36, 12),
                    oval(6, hair, 257, 181, 11, 11, 4), dot(6, 253, 178, 4, nil, snow)])
            case .laptop:
                return ("Moon Laptop", "Open the laptop and add a crescent sticker.", .front, [
                    panel(pop, 109, 182, 102, 59, 9),
                    patch(6, gold, "M 168 193 C 126 186 136 247 179 221 Q 153 216 168 193 Z", 4),
                    patch(6, main, "M 97 238 L 223 238 Q 221 251 202 251 L 118 251 Q 99 251 97 238 Z", 4),
                    twinkle(6, 181, 202, 9, light)])
            case .scooter:
                return ("Dash Scooter", "Connect the scooter handle, deck and wheels.", .right, [
                    panel(main, 228, 187, 16, 113), panel(gold, 75, 291, 170, 12), panel(pop, 207, 183, 58, 15),
                    oval(6, pop, 74, 301, 13, 13, 4), oval(6, pop, 239, 301, 13, 13, 4),
                    dot(6, 74, 301, 4), dot(6, 239, 301, 4)])
            case .skates:
                return ("Comet Roller Skates", "Give each sneaker two wheels and a star.", .free, both([
                    oval(6, gold, 116, 305, 10, 10, 4), oval(6, gold, 145, 305, 10, 10, 4),
                    star(6, pop, 119, 277, 11), line(6, "M 57 267 L 89 267 M 43 281 L 76 281", 4)]))
            case .yoyo:
                return ("Spin Yo-Yo", "Loop the string and stack two yo-yo discs.", .right, [
                    line(6, "M 232 215 L 267 278 L 281 198 L 241 212", 3.5),
                    oval(6, main, 262, 270, 28, 28, 4), oval(6, pop, 273, 270, 27, 27, 4),
                    star(6, gold, 273, 270, 17), line(6, "M 298 238 Q 289 230 277 231", 4)])
            case .wand:
                return ("Starlight Wand", "Top the wand with a big five-point star.", .right, [
                    patch(6, gold, "M 219 240 L 260 121 L 273 126 L 232 245 Z", 4),
                    star(6, pop, 267, 124, 40), star(6, gold, 267, 124, 20),
                    twinkle(6, 285, 56, 13, light), twinkle(6, 256, 69, 8, gold)])
            case .bubbles:
                return ("Bubble Maker", "Add a bubble blower and floating circles.", .right, [
                    panel(main, 230, 177, 19, 61), panel(pop, 214, 149, 68, 46, 16),
                    panel(gold, 270, 145, 18, 50), star(6, light, 242, 171, 13),
                    oval(6, light, 276, 99, 22, 22, 4), oval(6, pop, 295, 59, 12, 12, 3.5),
                    oval(6, main, 280, 132, 7, 7, 3)])
            case .kite:
                return ("Rainbow Kite", "Join the kite corners. Curl the flying line.", .right, [
                    line(6, "M 229 226 C 261 194 207 159 259 123 M 275 163 Q 307 181 277 198 Q 260 211 289 231", 4),
                    patch(6, pop, "M 263 42 L 308 83 L 275 163 L 222 94 Z", 5),
                    patch(6, gold, "M 263 42 L 308 83 L 269 88 Z", 4),
                    patch(6, main, "M 222 94 L 269 88 L 275 163 Z", 4), panel(gold, 224, 185, 26, 43)])
            case .radio:
                return ("Trail Walkie Talkie", "Add the walkie talkie's aerial and grille.", .right, [
                    panel(gold, 258, 81, 14, 53), panel(main, 222, 126, 57, 91, 13),
                    panel(light, 231, 138, 39, 21), line(6, "M 236 170 L 265 170 M 236 180 L 265 180 M 236 190 L 265 190", 4),
                    line(6, "M 277 97 Q 291 89 284 76 M 284 107 Q 307 92 298 68", 4)])
            case .phone:
                return ("Panda Phone", "Round the phone case. Add panda ears and eyes.", .right, [
                    oval(6, hair, 227, 134, 13, 13, 4), oval(6, hair, 274, 134, 13, 13, 4),
                    panel(light, 221, 130, 59, 87, 13), panel(pop, 229, 139, 23, 12), dot(6, 236, 145, 4),
                    oval(6, hair, 237, 170, 9, 11, 3), oval(6, hair, 264, 170, 9, 11, 3),
                    dot(6, 238, 168, 3, nil, snow), dot(6, 265, 168, 3, nil, snow), dot(6, 251, 183, 4, 3)])
            case .goggles:
                return ("Orbit VR Goggles", "Rest the goggles above the eyes. Add a strap.", .head, [
                    panel(pop, 70, 38, 180, 39, 15), panel(main, 92, 26, 136, 60, 19),
                    patch(6, hair, "M 107 49 Q 107 38 119 38 L 201 38 Q 213 38 213 49 L 213 65 Q 213 78 196 76 L 160 66 L 124 76 Q 107 78 107 65 Z", 4),
                    twinkle(6, 135, 55, 11, gold), twinkle(6, 185, 55, 11, light)])
            case .camcorder:
                return ("Movie Camcorder", "Add a flared lens and two round movie reels.", .palm, [
                    oval(6, main, 237, 130, 18, 18, 4), oval(6, main, 273, 130, 18, 18, 4),
                    dot(6, 237, 130, 6), dot(6, 273, 130, 6), panel(pop, 213, 147, 67, 55, 10),
                    patch(6, gold, "M 276 163 L 303 151 L 303 198 L 276 185 Z", 4),
                    patch(6, light, "M 233 162 L 254 174 L 233 188 Z", 4)])
            case .turntable:
                return ("Vinyl Turntable", "Circle the record. Bend the turntable arm.", .front, [
                    panel(pop, 99, 181, 122, 76, 11), oval(6, hair, 150, 218, 34, 34, 4),
                    oval(6, main, 150, 218, 17, 17, 4), dot(6, 150, 218, 5),
                    line(6, "M 199 195 L 190 229 L 173 234", 6), oval(6, gold, 199, 195, 8, 8, 4)])
            case .fan:
                return ("Daisy Fan", "Space four petals around the fan center.", .right, [
                    patch(6, pop, "M 222 231 L 247 164 L 265 171 L 240 237 Z", 4), oval(6, main, 263, 146, 44, 44, 5),
                    oval(6, light, 263, 126, 11, 16, 3), oval(6, light, 263, 166, 11, 16, 3),
                    oval(6, light, 243, 146, 16, 11, 3), oval(6, light, 283, 146, 16, 11, 3),
                    oval(6, gold, 263, 146, 11, 11, 4)])
            case .lantern:
                return ("Firefly Lantern", "Loop the lantern handle over a glowing star.", .palm, [
                    line(6, "M 229 137 Q 247 80 265 137", 5),
                    patch(6, light, "M 224 134 L 270 134 L 278 194 L 216 194 Z", 5),
                    panel(main, 215, 126, 64, 16), panel(main, 210, 186, 74, 16), star(6, gold, 247, 164, 16),
                    line(6, "M 286 146 L 297 133 M 289 160 L 305 160 M 287 173 L 300 181", 4)])
            case .rocket:
                return ("Toy Rocket", "Point the rocket nose. Add fins and a window.", .palm, [
                    patch(6, pop, "M 253 141 Q 207 151 211 202 L 253 187 L 295 202 Q 299 151 253 141 Z", 5),
                    patch(6, light, "M 253 85 Q 293 118 271 201 L 235 201 Q 213 118 253 85 Z", 5),
                    patch(6, main, "M 228 127 Q 232 101 253 85 Q 274 101 278 127 Z", 4),
                    oval(6, gold, 253, 155, 15, 15, 4)])
            case .plane:
                return ("Model Airplane", "Stretch the plane body and add wide wings.", .palm, [
                    patch(6, pop, "M 246 164 L 232 126 L 254 126 L 278 164 Z", 4),
                    patch(6, main, "M 195 181 L 188 148 L 202 148 L 220 157 L 273 157 Q 290 157 299 175 Q 287 190 238 185 Z", 5),
                    patch(6, gold, "M 241 172 L 205 201 L 233 201 L 277 172 Z", 4),
                    line(6, "M 298 151 L 298 196", 5), dot(6, 232, 168, 4), dot(6, 218, 168, 4)])
            case .clock:
                return ("Bell Alarm Clock", "Cap the clock with bells. Set the hands.", .front, [
                    oval(6, gold, 128, 187, 20, 13, 4), oval(6, gold, 192, 187, 20, 13, 4),
                    oval(6, main, 160, 219, 47, 42, 5), oval(6, light, 160, 219, 36, 32, 4),
                    line(6, "M 158 198 L 158 219 L 177 228", 5), dot(6, 158, 219, 5)])
            case .pinball:
                return ("Pocket Pinball", "Add round bumpers and two pinball flippers.", .front, [
                    panel(main, 104, 178, 112, 82, 10), panel(light, 116, 187, 88, 63),
                    oval(6, gold, 137, 206, 10, 10, 4), oval(6, pop, 178, 202, 9, 9, 4),
                    star(6, main, 159, 217, 10), dot(6, 185, 222, 5),
                    line(6, "M 131 231 L 150 240 M 189 231 L 170 240", 6)])
            case .flashlight:
                return ("Beam Flashlight", "Flare the flashlight head and add light rays.", .right, [
                    patch(6, main, "M 210 241 L 238 167 L 265 181 L 233 251 Z", 5),
                    patch(6, pop, "M 237 177 L 235 132 L 298 162 L 260 189 Z", 4),
                    patch(6, gold, "M 235 132 Q 268 116 298 162 Q 257 167 235 132 Z", 4),
                    line(6, "M 256 112 L 248 87 M 273 113 L 283 91 M 287 128 L 306 113", 5)])
            case .projector:
                return ("Galaxy Projector", "Dome the projector and scatter tiny stars.", .palm, [
                    patch(6, hair, "M 211 183 C 210 110 284 110 283 183 Z", 5), panel(pop, 205, 178, 84, 23),
                    star(6, gold, 247, 155, 14), line(6, "M 236 190 L 258 190", 4),
                    star(6, gold, 280, 76, 19), twinkle(6, 252, 45, 12, light), twinkle(6, 260, 100, 11, gold)])
            }
        }
    }
}
