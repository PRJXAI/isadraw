import SwiftUI

enum Wildlife {
    static let designs: [Design] = [
        tiger, elephant, lion, koala, zebra, panda, reindeer, hippo,
        giraffe, armadillo, sloth, hedgehog, kangaroo, camel, raccoon, squirrel,
        toucan, peacock, flamingo, owl, macaw, penguin, hummingbird, pelican,
        chameleon, turtle, cobra, frog, axolotl, orca, octopus, clownfish,
        jellyfish, shark, seahorse, crab, narwhal, manta, bee, ladybug,
        dragonfly, snail, spider, grasshopper
    ]

    private static let cream = 0xFFF2CD, pearl = 0xF5FAFF, sand = 0xF9BD79, honey = 0xFFCE38
    private static let orange = 0xFF832F, rust = 0xD95631, coral = 0xFF625F, rose = 0xFF88A5
    private static let pink = 0xFFBED2, berry = 0xCF326C, plum = 0x723E75, cocoa = 0x854036
    private static let navy = 0x343055, slate = 0x565788, mist = 0xA6BCE1, blue = 0x3866CD
    private static let lilac = 0xCFA6FF, violet = 0x8751CF, sky = 0x65CFFF, ice = 0xB9F5F2
    private static let mint = 0x52E3BD, teal = 0x109F9F, leaf = 0x55C966, lime = 0xC0ED55

    private static func lesson(_ slug: String, _ title: String, _ paper: Int, _ palette: [Int],
                               _ steps: [String], _ parts: [Part]) -> Design {
        Design(id: "animals-" + slug, title: title, topic: .animals, paper: paper,
               palette: palette, steps: steps, parts: parts, showConstruction: true)
    }

    // Draw the left half, then reflect its shapes across the animal's centre line.
    private static func pair(_ parts: [Part]) -> [Part] {
        let flip = CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: 320, ty: 0)
        return parts + parts.map {
            Part(step: $0.step, path: $0.path.applying(flip), kind: $0.kind, color: $0.color, weight: $0.weight)
        }
    }

    private static func eyes(_ step: Int, _ x: CGFloat, _ y: CGFloat, _ r: CGFloat = 10) -> [Part] {
        eye(step, x, y, r) + eye(step, 320 - x, y, r)
    }

    private static var tiger: Design {
        var p = pair([
            oval(2, navy, 74, 80, 38, 40), oval(2, rose, 74, 82, 23, 24, 5)
        ])
        p += [patch(1, orange, "M 160 50 C 92 50 62 91 47 142 L 27 161 L 43 169 L 25 194 L 45 196 L 37 215 Q 91 268 160 272 Q 229 268 283 215 L 275 196 L 295 194 L 277 169 L 293 161 L 273 142 C 258 91 228 50 160 50 Z"),
              patch(3, navy, "M 139 52 Q 160 48 181 52 L 160 118 Z", 4)]
        p += pair([
            patch(3, navy, "M 90 70 Q 102 62 115 59 L 126 100 Z", 4),
            patch(3, navy, "M 61 108 L 103 127 L 52 132 Z", 4),
            patch(3, navy, "M 30 161 L 80 157 L 44 170 Z", 4),
            patch(3, navy, "M 38 216 L 86 199 L 55 231 Z", 4),
            patch(4, cream, "M 86 155 Q 88 122 133 145 Q 142 184 86 177 Z", 5),
            spot(rose, 78, 186, 15, 8)
        ])
        p += eyes(4, 115, 158, 13)
        p += [oval(5, rose, 160, 231, 25, 22),
              patch(5, cream, "M 160 190 C 88 147 67 259 144 234 L 160 220 L 176 234 C 253 259 232 147 160 190 Z"),
              patch(5, navy, "M 136 185 Q 139 174 160 175 Q 181 174 184 185 Q 183 197 160 208 Q 137 197 136 185 Z", 5),
              line(5, "M 160 208 L 160 220")]
        p += pair([line(6, "M 107 203 L 55 193 M 107 218 L 69 227", 4), dot(6, 125, 202, 3), dot(6, 134, 212, 3),
                   twinkle(6, 30, 66, 15, honey)])
        return lesson("tiger", "Bengal Tiger", 0x7CE3D3, [orange, navy, cream, rose, honey, teal], [
            "Shape the head with zigzag cheeks.", "Tuck two round ears behind it.", "Point dark stripes toward the centre.",
            "Draw two bright eyes under sloping brows.", "Add a fluffy muzzle, nose and tongue.", "Flick out whiskers and add sparkles."
        ], p)
    }

    private static var elephant: Design {
        var p = pair([
            patch(2, slate, "M 104 86 C 30 23 0 101 27 166 C 30 224 80 249 119 207 Z"),
            patch(2, pink, "M 91 107 C 50 61 21 97 46 159 Q 56 216 98 197 Z", 5)
        ])
        p += [patch(1, mist, "M 160 46 C 88 46 63 102 79 175 C 88 236 232 236 241 175 C 257 102 232 46 160 46 Z")]
        p += pair([patch(3, cream, "M 134 195 Q 125 228 85 231 Q 93 251 126 244 Q 152 240 153 212 Z", 5),
                   spot(rose, 106, 179, 14, 8), line(4, "M 100 120 Q 111 108 124 117", 4)])
        p += eyes(4, 114, 151, 12)
        p += [patch(3, mist, "M 134 184 C 130 327 283 312 280 196 L 239 191 C 236 256 178 252 185 184 Q 160 169 134 184 Z"),
              oval(3, slate, 260, 194, 21, 11, 5),
              line(4, "M 135 205 Q 148 201 161 206 M 141 227 L 158 225 M 191 288 L 195 271 M 220 288 L 217 275", 4),
              patch(5, sky, "M 266 142 C 260 107 278 99 288 98 Q 294 157 266 142 Z", 5),
              oval(5, sky, 267, 42, 12, 15, 5), twinkle(5, 216, 39, 19, honey)]
        return lesson("elephant", "African Elephant", 0xFFE599, [mist, slate, pink, cream, sky, honey], [
            "Draw a wide egg for the head.", "Fan out two enormous ears and their insides.", "Add ivory tusks and curl the trunk up.",
            "Draw happy eyes and short trunk wrinkles.", "Splash water from the tip and add a star."
        ], p)
    }

    private static var lion: Design {
        var p = [patch(1, rust, "M 160 33 Q 201 1 217 49 Q 269 37 265 94 Q 317 111 286 158 Q 321 204 268 224 Q 276 276 222 268 Q 204 316 160 284 Q 116 316 98 268 Q 44 276 52 224 Q -1 204 34 158 Q 3 111 55 94 Q 51 37 103 49 Q 119 1 160 33 Z")]
        p += pair([oval(2, honey, 84, 99, 32, 32), oval(2, cocoa, 82, 98, 17, 17, 5),
                   line(5, "M 68 155 L 48 143 M 79 207 L 63 216 M 117 248 L 109 268 M 123 67 L 118 53", 5)])
        p += [patch(2, honey, "M 160 82 C 61 82 44 207 117 223 Q 160 266 203 223 C 276 207 259 82 160 82 Z"),
              patch(3, orange, "M 112 92 Q 154 44 214 83 L 187 90 L 199 106 Q 174 104 159 88 L 161 110 Z", 5),
              patch(4, cream, "M 141 165 Q 160 148 179 165 C 239 193 207 227 160 214 C 113 227 81 193 141 165 Z"),
              patch(4, navy, "M 139 168 Q 160 160 181 168 Q 177 183 160 186 Q 143 183 139 168 Z", 4),
              line(4, "M 160 186 L 160 195 Q 148 205 138 194 M 160 195 Q 172 205 182 194", 4)]
        p += eyes(3, 119, 142)
        p += pair([spot(rose, 108, 166, 12, 7), dot(5, 124, 184, 3), dot(5, 131, 178, 3), twinkle(5, 40, 50, 16, cream)])
        return lesson("lion", "Golden Lion", 0xFFA8BB, [honey, rust, cocoa, cream, orange, navy], [
            "Loop big petals around a sunny mane.", "Nest round ears behind a golden face.", "Sweep in a fringe and add bright eyes.",
            "Make a soft muzzle and a smiling mouth.", "Sprinkle dots, mane strokes and stars."
        ], p)
    }

    private static var koala: Design {
        var p = pair([
            patch(1, mist, "M 116 117 C 134 44 65 21 39 61 L 30 52 L 30 78 L 17 76 L 24 98 L 14 100 C 25 173 87 175 116 117 Z"),
            oval(1, pink, 65, 103, 30, 34, 5)
        ])
        p += [patch(2, mist, "M 150 78 L 135 59 L 166 68 L 182 52 L 184 77 C 252 84 295 226 208 234 Q 160 246 112 234 C 25 226 68 77 150 78 Z"),
              oval(3, pearl, 160, 197, 50, 37, 5),
              patch(3, navy, "M 160 132 C 128 132 115 194 160 194 C 205 194 192 132 160 132 Z"),
              spot(slate, 149, 152, 6, 10), line(3, "M 145 206 Q 158 221 177 205", 4)]
        p += eyes(3, 106, 150)
        p += pair([spot(rose, 99, 174, 15, 9)])
        p += [patch(4, teal, "M 66 284 L 251 219 L 258 240 L 73 305 Z"),
              patch(4, mint, "M 251 229 Q 235 198 296 159 Q 301 217 251 229 Z"),
              patch(4, mint, "M 247 232 Q 292 218 297 271 Q 264 274 247 232 Z"),
              line(4, "M 271 198 L 249 231 L 272 248", 4),
              oval(5, mist, 113, 273, 25, 23), oval(5, mist, 203, 242, 25, 23),
              line(5, "M 108 295 L 105 283 M 120 294 L 118 280 M 200 264 L 197 251 M 212 261 L 209 249", 4)]
        return lesson("koala", "Eucalyptus Koala", 0xB5F8DA, [mist, pink, pearl, navy, mint, teal], [
            "Draw two shaggy ears with oval centres.", "Join them with a wide, tufted head.", "Draw round eyes and a huge bean nose.",
            "Tilt a branch and grow two leaves.", "Wrap two little paws around the branch."
        ], p)
    }

    private static var zebra: Design {
        var p = pair([
            patch(1, pearl, "M 109 115 Q 42 100 48 31 Q 111 34 121 101 Z"),
            patch(1, rose, "M 105 95 Q 65 86 67 52 Q 101 57 105 95 Z", 5)
        ])
        p += [patch(1, navy, "M 126 122 Q 98 68 123 26 L 140 42 L 161 14 L 173 40 L 208 22 L 205 57 L 220 53 L 199 112 Z"),
              patch(2, pearl, "M 160 73 C 52 73 87 167 91 232 Q 160 281 229 232 C 233 167 268 73 160 73 Z"),
              patch(3, navy, "M 141 75 Q 160 71 179 75 L 160 149 Z", 4)]
        p += pair([patch(3, navy, "M 95 102 L 142 121 L 115 84 Z", 4),
                   patch(3, navy, "M 85 132 L 110 147 L 85 155 Z", 4),
                   patch(3, navy, "M 86 172 L 145 184 L 91 197 Z", 4),
                   oval(4, sky, 126, 151, 16, 20, 4), line(4, "M 111 143 L 103 135", 4)])
        p += eyes(4, 128, 152, 9)
        p += [oval(5, slate, 160, 239, 88, 55), line(5, "M 139 260 Q 160 279 181 260")]
        p += pair([oval(5, navy, 119, 227, 12, 16, 4), twinkle(5, 44, 178, 20, honey)])
        return lesson("zebra", "Plains Zebra", 0xFFD98A, [pearl, navy, rose, slate, sky, honey], [
            "Point two ears beside a spiky mane.", "Pull a long face down from the ears.", "Stripe the forehead and cheeks with triangles.",
            "Add oval eyes with tiny lashes.", "Finish a wide muzzle, nostrils and a grin."
        ], p)
    }

    private static var panda: Design {
        var p = pair([oval(1, navy, 80, 79, 43, 42), oval(1, slate, 80, 79, 24, 22, 5)])
        p += [patch(2, pearl, "M 160 56 C 53 56 4 193 102 216 Q 160 229 218 216 C 316 193 267 56 160 56 Z")]
        p += pair([patch(3, navy, "M 134 117 C 109 84 51 142 84 165 C 112 181 152 139 134 117 Z", 5),
                   spot(pink, 93, 181, 18, 8)])
        p += eyes(3, 113, 134, 13)
        p += [oval(3, navy, 160, 161, 15, 10, 4), line(3, "M 160 171 L 160 181 Q 149 194 137 181 M 160 181 Q 171 194 183 181", 4),
              patch(4, leaf, "M 34 227 L 270 244 L 266 269 L 32 252 Z"),
              line(4, "M 66 230 L 64 254 M 152 236 L 150 260 M 242 242 L 240 267"),
              patch(4, lime, "M 245 244 Q 235 188 295 175 Q 294 230 245 244 Z"),
              patch(4, leaf, "M 246 245 Q 267 205 306 237 Q 283 260 246 245 Z", 5)]
        p += pair([oval(5, navy, 106, 248, 32, 38), oval(5, rose, 106, 260, 15, 12, 4),
                   oval(5, rose, 91, 238, 5, 6, 3), oval(5, rose, 106, 230, 5, 6, 3), oval(5, rose, 121, 238, 5, 6, 3)])
        return lesson("panda", "Giant Panda", 0xFFCEDF, [pearl, navy, slate, leaf, lime, rose], [
            "Start with two round ears.", "Shape a face with big, soft cheeks.", "Give the eyes tilted patches and add a smile.",
            "Draw a leafy bamboo stick with notches.", "Add paws with a pad and three toes each."
        ], p)
    }

    private static var reindeer: Design {
        var p = pair([
            patch(1, cocoa, "M 132 140 C 88 117 52 103 46 46 Q 48 24 65 38 L 76 72 Q 94 79 83 33 C 79 11 104 12 107 31 L 109 71 L 124 50 Q 146 40 141 64 L 118 95 L 152 131 Z"),
            patch(2, sand, "M 104 167 Q 42 184 19 110 Q 86 100 104 167 Z"),
            patch(2, rose, "M 93 156 Q 61 161 39 123 Q 77 119 93 156 Z", 4)
        ])
        p += [patch(3, sand, "M 160 111 Q 63 115 85 216 L 111 261 Q 160 300 209 261 L 235 216 Q 257 115 160 111 Z")]
        p += eyes(4, 119, 190, 11)
        p += pair([spot(rose, 108, 213, 11, 7), line(4, "M 105 166 Q 113 158 123 160", 4),
                   dot(4, 142, 142, 5, nil, snow), dot(4, 151, 158, 4, nil, snow), twinkle(5, 45, 237, 18, honey)])
        p += [oval(5, cream, 160, 250, 57, 41), line(5, "M 144 263 Q 160 279 176 263"),
              oval(5, coral, 160, 230, 32, 23), spot(pink, 149, 222, 9, 6)]
        return lesson("reindeer", "Reindeer", 0xB4E5FF, [sand, cocoa, cream, coral, rose, honey], [
            "Branch the antlers into three rounded tips.", "Point the ears out like leaves.", "Fit a tapered head between the ears.",
            "Add eyes, eyebrows and forehead spots.", "Draw a muzzle, a shiny nose and stars."
        ], p)
    }

    private static var hippo: Design {
        var p = pair([oval(1, violet, 78, 57, 25, 23), oval(1, rose, 78, 57, 12, 11, 4)])
        p += [patch(1, lilac, "M 54 138 Q 60 17 130 49 Q 160 66 190 49 Q 260 17 266 138 L 245 225 Q 230 292 160 292 Q 90 292 75 225 Z"),
              oval(2, plum, 160, 188, 94, 90),
              patch(2, rose, "M 94 245 Q 112 204 160 224 Q 208 204 226 245 C 192 290 128 290 94 245 Z", 5),
              line(2, "M 160 224 L 160 236", 4)]
        p += pair([patch(3, cream, "M 96 233 Q 83 206 103 191 Q 120 202 122 226 Q 120 252 96 233 Z", 5),
                   patch(3, cream, "M 122 151 L 157 151 L 157 187 Q 134 195 123 184 Z", 5)])
        p += [patch(4, lilac, "M 160 111 C 75 69 11 136 55 173 Q 85 193 121 162 Q 160 147 199 162 Q 235 193 265 173 C 309 136 245 69 160 111 Z")]
        p += pair([oval(4, violet, 103, 132, 16, 12, 5), spot(pink, 72, 152, 15, 7),
                   line(5, "M 85 85 Q 100 58 116 85", 7), oval(5, sky, 40, 222, 12, 14, 4), oval(5, sky, 60, 262, 8, 8, 4)])
        return lesson("hippo", "Yawning Hippo", 0x95EEED, [lilac, violet, plum, rose, cream, sky], [
            "Start with tiny ears and a huge head.", "Open a big oval mouth and curve the tongue.", "Add two tusks and two square teeth.",
            "Overlap the teeth with a bumpy snout.", "Arc sleepy eyes and float some bubbles."
        ], p)
    }

    private static var giraffe: Design {
        var p = [patch(1, rust, "M 132 131 L 113 282 L 67 276 L 82 250 L 64 246 L 87 217 L 72 211 L 99 180 L 81 171 Z"),
                 patch(1, honey, "M 127 119 L 182 139 L 171 288 Q 116 307 84 279 Z"),
                 patch(2, honey, "M 126 86 L 110 42 L 126 36 L 146 81 Z"),
                 patch(2, honey, "M 166 79 L 180 34 L 196 42 L 188 85 Z"),
                 oval(2, rust, 114, 39, 17, 16), oval(2, rust, 190, 35, 17, 16),
                 patch(2, honey, "M 126 113 Q 57 128 45 63 Q 110 46 126 113 Z"),
                 patch(2, coral, "M 110 103 Q 79 105 65 78 Q 91 73 110 103 Z", 4),
                 patch(3, honey, "M 114 154 C 67 76 185 34 222 108 L 250 140 L 219 190 L 159 175 Q 122 173 114 154 Z"),
                 oval(3, cream, 229, 163, 51, 40), line(4, "M 212 172 Q 220 190 243 179"),
                 dot(4, 240, 150, 6), dot(4, 258, 153, 5), line(4, "M 149 109 L 139 99 M 157 105 L 151 92", 4),
                 spot(coral, 143, 143, 15, 8),
                 patch(5, rust, "M 112 178 L 135 183 L 133 207 L 102 217 Z", 4),
                 patch(5, rust, "M 177 212 L 155 206 L 142 229 L 157 247 L 175 243 Z", 4),
                 patch(5, rust, "M 90 257 L 114 244 L 132 265 L 120 293 Q 100 291 84 279 Z", 4),
                 twinkle(5, 264, 66, 23, cream), twinkle(5, 230, 251, 17, coral)]
        p += eye(4, 162, 119, 14)
        return lesson("giraffe", "Masai Giraffe", 0x7FECD6, [honey, cream, coral, rust, orange, teal], [
            "Tilt a long neck beside a jagged mane.", "Top two short horns with circles. Add an ear.", "Curve the head into a big oval muzzle.",
            "Add lashes, nostrils and a crooked smile.", "Fit puzzle spots along the neck and add stars."
        ], p)
    }

    private static var armadillo: Design {
        var p = [patch(2, plum, "M 86 178 Q 41 210 14 164 Q 19 246 104 207 Z"),
                 line(2, "M 39 186 L 31 200 M 58 190 L 53 214", 4),
                 oval(2, coral, 109, 222, 29, 22), oval(2, coral, 193, 222, 29, 22),
                 line(2, "M 120 240 L 118 232 M 204 240 L 201 231", 4),
                 patch(1, violet, "M 58 213 C 48 30 242 41 247 206 Q 145 236 58 213 Z"),
                 patch(3, lilac, "M 98 105 Q 110 94 130 88 Q 92 141 109 222 L 82 219 Q 70 150 98 105 Z", 5),
                 patch(3, lilac, "M 154 86 Q 177 86 194 97 Q 142 132 158 222 L 132 223 Q 116 153 154 86 Z", 5),
                 patch(3, lilac, "M 216 115 Q 229 129 235 146 Q 200 163 203 216 L 181 220 Q 171 158 216 115 Z", 5),
                 oval(4, rose, 251, 131, 14, 33),
                 patch(4, coral, "M 191 161 C 176 95 218 88 224 151 Q 263 121 296 210 Q 246 241 188 204 Z"),
                 line(5, "M 204 127 L 210 149 M 261 204 Q 268 215 279 210", 4),
                 oval(5, plum, 292, 205, 11, 12, 4), spot(rose, 223, 201, 15, 7),
                 twinkle(5, 48, 113, 21, honey), twinkle(5, 202, 51, 17, honey)]
        p += eye(5, 242, 178, 11)
        return lesson("armadillo", "Three-Banded Armadillo", 0xFFDCA4, [violet, plum, lilac, rose, coral, honey], [
            "Start with a low dome for the shell.", "Add a curling tail and two small feet.", "Bend three armour bands over the shell.",
            "Draw long ears and a pointy face.", "Add a shiny eye, a button nose and stars."
        ], p)
    }

    private static var sloth: Design {
        var p = [patch(1, cocoa, "M 22 70 L 298 48 L 299 71 L 24 96 Z"),
                 patch(1, lime, "M 242 53 Q 261 10 301 23 Q 287 54 242 53 Z"),
                 patch(1, leaf, "M 58 94 Q 47 142 18 143 Q 9 107 58 94 Z"),
                 patch(2, sand, "M 84 147 C 115 73 264 100 261 188 Q 257 262 138 245 Q 50 231 84 147 Z"),
                 patch(3, sand, "M 245 215 C 293 180 276 42 233 42 Q 211 40 211 76 L 228 78 Q 206 148 187 167 Q 186 205 245 215 Z"),
                 patch(3, sand, "M 109 196 C 67 197 53 42 105 53 Q 121 54 119 83 L 102 84 L 150 139 Z"),
                 line(3, "M 92 82 L 94 68 M 104 82 L 105 67 M 221 76 L 223 62 M 234 76 L 234 61", 4),
                 oval(4, sand, 133, 216, 92, 75),
                 patch(4, cream, "M 133 175 C 52 130 30 273 133 273 C 236 273 214 130 133 175 Z", 5),
                 patch(5, cocoa, "M 65 229 Q 54 204 92 189 Q 122 188 114 213 L 78 249 Z", 4),
                 patch(5, cocoa, "M 201 229 Q 212 204 174 189 Q 144 188 152 213 L 188 249 Z", 4),
                 oval(5, navy, 133, 219, 13, 9, 4), line(5, "M 110 235 Q 132 258 156 235 M 163 207 Q 176 197 187 209", 5)]
        p += eye(5, 96, 207, 9)
        return lesson("sloth", "Three-Toed Sloth", 0x9DEADC, [cocoa, sand, cream, lime, leaf, navy], [
            "Stretch a branch between two leaves.", "Hang an oval body below it.", "Curl long limbs back up over the branch.",
            "Add a round head with a heart-shaped face.", "Tilt the eye bands. Give one eye a wink."
        ], p)
    }

    private static var hedgehog: Design {
        var p = [oval(2, sand, 98, 254, 31, 21), oval(2, sand, 209, 254, 31, 21),
                 patch(1, cocoa, "M 37 215 L 23 173 L 46 175 L 33 134 L 57 136 L 55 94 L 79 101 L 87 63 L 108 78 L 134 45 L 149 72 L 179 49 L 192 81 L 228 68 L 225 102 L 256 97 L 246 139 L 269 156 L 237 231 Q 93 284 37 215 Z"),
                 patch(2, cream, "M 68 232 Q 118 239 138 166 Q 166 90 231 137 L 281 196 C 266 254 166 279 68 232 Z"),
                 oval(3, sand, 158, 148, 25, 27), oval(3, rose, 157, 150, 12, 14, 4),
                 patch(3, navy, "M 263 195 Q 281 169 296 188 Q 295 208 276 211 Z", 5),
                 line(3, "M 239 212 Q 243 225 259 218", 4), spot(rose, 196, 201, 16, 9),
                 patch(4, rust, "M 58 217 L 50 177 L 87 189 Z", 4), patch(4, rust, "M 96 181 L 66 131 L 111 139 Z", 4),
                 patch(4, rust, "M 127 124 L 110 94 L 142 100 Z", 4), patch(4, rust, "M 176 111 L 165 86 L 194 92 Z", 4),
                 patch(5, rose, "M 244 60 C 214 31 263 12 267 41 C 286 15 311 57 267 72 Z", 5)]
        p += eye(3, 224, 172, 12)
        return lesson("hedgehog", "European Hedgehog", 0xFFDE9C, [cocoa, sand, cream, rose, rust, navy], [
            "Zigzag around a domed back.", "Tuck feet under a sweeping cream belly.", "Add an ear, an eye and a shiny nose.",
            "Scatter triangles among the spines.", "Float a small heart above the nose."
        ], p)
    }

    private static var kangaroo: Design {
        var p = [patch(2, rust, "M 163 190 L 221 249 Q 277 237 271 263 L 200 272 L 138 228 Z"),
                 patch(1, orange, "M 22 257 Q 92 228 109 188 Q 129 140 178 107 L 211 117 C 229 202 189 249 138 246 Q 76 278 22 257 Z"),
                 patch(2, orange, "M 126 174 C 74 217 135 284 168 253 L 204 291 L 274 291 Q 286 266 220 268 L 180 213 Q 181 182 160 174 Q 140 164 126 174 Z"),
                 patch(3, orange, "M 221 75 Q 226 18 259 18 Q 271 68 236 92 Z"),
                 patch(3, orange, "M 181 121 C 157 105 168 84 180 76 Q 127 56 143 15 Q 179 15 199 67 Q 236 57 249 90 L 289 110 Q 285 148 218 139 Z"),
                 patch(3, rose, "M 185 70 Q 160 61 157 37 Q 176 41 185 70 Z", 4),
                 oval(4, sand, 212, 169, 11, 20, 4), oval(4, sand, 247, 171, 10, 23, 4),
                 oval(4, sand, 231, 189, 29, 23, 5), dot(4, 243, 195, 5),
                 patch(4, cream, "M 185 196 Q 224 211 260 195 Q 251 263 196 238 Z"),
                 patch(5, orange, "M 172 149 Q 163 186 202 195 Q 228 192 209 171 L 190 149 Z", 5),
                 oval(5, navy, 281, 111, 12, 10, 4), line(5, "M 245 117 Q 254 130 265 122 M 248 290 L 244 283 M 260 290 L 256 282", 4),
                 spot(rose, 218, 118, 12, 6)]
        p += eye(5, 228, 95, 10) + eye(4, 224, 184, 6)
        return lesson("kangaroo", "Red Kangaroo", 0xAFE8F9, [orange, rust, rose, cream, sand, navy], [
            "Sweep a long tail into an upright body.", "Bend two strong legs into long flat feet.", "Point tall ears above a narrow face.",
            "Nest a tiny joey in a curved pouch.", "Hug it with a short arm and finish the face."
        ], p)
    }

    private static var camel: Design {
        var p = [line(2, "M 77 161 Q 47 142 38 181", 7), oval(2, cocoa, 35, 190, 9, 15, 5)]
        for x in [80, 175] {
            p += [patch(2, sand, "M \(x) 187 L \(x + 29) 188 L \(x + 22) 257 Q \(x + 46) 257 \(x + 41) 277 L \(x) 277 Z")]
        }
        p += [patch(1, sand, "M 67 199 C 46 137 82 148 101 82 Q 126 37 150 96 Q 185 53 202 124 C 230 161 201 52 250 66 Q 254 213 201 208 Q 117 234 67 199 Z"),
              oval(3, sand, 227, 53, 14, 24),
              patch(3, sand, "M 214 84 C 210 36 267 47 269 70 Q 309 82 287 109 Q 253 128 214 84 Z"),
              line(3, "M 257 96 Q 268 108 291 101", 4), dot(3, 281, 87, 5),
              patch(4, coral, "M 87 132 Q 141 146 195 132 L 189 187 Q 140 210 93 187 Z"),
              patch(4, teal, "M 141 141 L 172 164 L 141 189 L 110 164 Z", 5), oval(4, honey, 141, 164, 10, 10, 4),
              line(5, "M 95 188 L 90 199 M 115 196 L 113 207 M 141 199 L 141 210 M 166 196 L 168 207 M 187 188 L 192 199", 4),
              oval(5, honey, 57, 57, 25, 25, 5), line(5, "M 20 57 L 13 57 M 57 19 L 57 12 M 57 95 L 57 102 M 24 24 L 30 30 M 90 24 L 84 30", 4)]
        p += eye(3, 245, 75, 8)
        return lesson("camel", "Bactrian Camel", 0xA6ECF0, [sand, cocoa, coral, teal, honey, cream], [
            "Curve two humps into a long raised neck.", "Add long legs, broad feet and a tufted tail.", "Add a small ear, eye and smiling mouth.",
            "Drape a blanket with a diamond pattern.", "Add short tassels and a desert sun."
        ], p)
    }

    private static var raccoon: Design {
        var p = [patch(1, mist, "M 160 227 C 243 237 188 75 277 67 C 333 73 289 282 178 274 Z"),
                 patch(2, navy, "M 232 103 Q 269 103 297 136 L 288 168 Q 263 132 218 143 Z", 5),
                 patch(2, navy, "M 210 175 Q 253 172 275 207 L 252 238 Q 227 204 201 206 Z", 5),
                 patch(2, navy, "M 251 78 Q 295 47 298 111 Z", 5),
                 oval(1, slate, 140, 212, 86, 71), oval(3, pearl, 128, 226, 57, 50),
                 oval(3, navy, 79, 267, 32, 19), oval(3, navy, 187, 273, 32, 19),
                 patch(4, slate, "M 44 131 Q 23 68 49 35 Q 81 33 107 78 Z"),
                 patch(4, slate, "M 142 79 Q 163 33 194 31 Q 218 72 202 124 Z"),
                 patch(4, mist, "M 40 133 Q 51 71 123 67 Q 191 70 206 129 L 222 148 Q 135 231 23 150 Z"),
                 patch(5, navy, "M 41 142 Q 74 89 123 135 Q 170 90 203 140 Q 166 182 123 155 Q 80 183 41 142 Z"),
                 oval(5, pearl, 123, 170, 35, 23, 5), oval(5, navy, 123, 160, 14, 10, 4), line(5, "M 113 177 Q 123 187 133 177", 4),
                 patch(6, coral, "M 129 248 C 55 204 125 181 130 214 C 149 177 203 210 129 248 Z", 5),
                 oval(6, slate, 85, 216, 22, 16, 5), oval(6, slate, 174, 216, 22, 16, 5)]
        p += eye(5, 81, 139, 11) + eye(5, 165, 139, 11)
        return lesson("raccoon", "Raccoon", 0xFFCEAD, [mist, navy, slate, pearl, coral, honey], [
            "Sit an oval body beside a tall curved tail.", "Wrap dark bands around the tail.", "Give the body a belly and two feet.",
            "Shape pointed ears and a wide face.", "Draw a mask, eyes and a round muzzle.", "Hold a heart between two little paws."
        ], p)
    }

    private static var squirrel: Design {
        var p = [patch(1, rust, "M 184 266 C 12 303 -21 71 87 39 C 180 9 198 127 132 142 Q 91 151 89 113 C 36 147 130 230 175 203 Z"),
                 patch(2, orange, "M 149 239 Q 39 225 41 129 C 50 29 166 43 139 103 Q 119 67 87 101 Q 25 156 149 239 Z", 5),
                 oval(2, orange, 183, 212, 71, 66), oval(2, cream, 210, 218, 42, 52, 5),
                 oval(2, rust, 160, 236, 43, 42), oval(2, orange, 191, 274, 51, 18),
                 patch(3, orange, "M 174 106 Q 143 70 162 30 Q 199 33 207 79 Z"),
                 patch(3, orange, "M 223 99 Q 217 54 249 33 Q 272 63 254 108 Z"),
                 patch(3, orange, "M 150 133 Q 165 64 221 78 Q 258 86 269 123 L 286 131 C 278 183 166 195 150 133 Z"),
                 patch(4, cream, "M 173 162 Q 201 116 244 143 Q 262 123 281 134 Q 273 183 173 162 Z", 5),
                 dot(4, 279, 132, 9), line(4, "M 240 149 Q 246 162 261 151", 4),
                 patch(5, honey, "M 233 202 L 286 188 Q 298 237 275 248 Q 242 245 233 202 Z"),
                 line(5, "M 255 185 L 252 175", 6), oval(5, cocoa, 257, 196, 34, 15), oval(5, orange, 224, 211, 24, 16, 5)]
        p += eye(4, 234, 116, 12)
        return lesson("squirrel", "Red Squirrel", 0x9DEDD3, [orange, rust, cream, honey, cocoa, leaf], [
            "Curl a bushy tail into a big spiral.", "Stripe the tail. Stack round body and leg shapes.", "Add a pointed face with two tall ears.",
            "Sweep a pale cheek under a bright eye.", "Rest a paw on a capped acorn."
        ], p)
    }

    private static var toucan: Design {
        var p = [patch(2, navy, "M 70 200 L 20 279 Q 53 302 119 229 Z"),
                 patch(2, teal, "M 46 266 L 274 230 L 279 249 L 48 288 Z"),
                 patch(1, navy, "M 186 97 C 176 8 50 42 57 128 C 15 236 152 310 187 198 Q 198 174 186 97 Z"),
                 patch(3, cream, "M 179 78 C 115 45 87 130 127 171 Q 146 228 179 216 Q 206 185 179 78 Z"),
                 patch(3, teal, "M 75 137 C 117 131 128 191 58 221 Q 31 177 75 137 Z"),
                 line(3, "M 54 206 Q 77 191 81 173 M 66 215 L 88 196", 4),
                 patch(4, honey, "M 161 76 C 228 9 322 66 291 165 Q 272 126 237 128 L 166 130 Z"),
                 patch(4, orange, "M 164 112 Q 235 85 286 126 Q 235 124 220 143 L 166 135 Z", 5),
                 patch(4, coral, "M 268 62 Q 310 97 291 165 L 264 134 Q 249 95 268 62 Z"),
                 oval(5, honey, 134, 106, 20, 22, 4),
                 line(5, "M 106 258 L 104 241 Q 110 233 116 242 L 119 256 M 143 254 L 141 239 Q 147 231 153 240 L 156 252", 7)]
        p += eye(5, 136, 104, 11)
        return lesson("toucan", "Toco Toucan", 0x9DEECE, [navy, coral, cream, teal, honey, orange], [
            "Draw a tall pear-shaped body.", "Add a long tail and a sloping perch.", "Curve in a pale chest and a folded wing.",
            "Stretch out a huge beak with a bright tip.", "Ring the eye and hook toes over the perch."
        ], p)
    }

    private static var peacock: Design {
        var p = [patch(1, teal, "M 160 252 C -52 253 -1 28 99 60 Q 160 -19 221 60 C 321 28 372 253 160 252 Z")]
        p += pair([patch(1, mint, "M 157 240 C -32 210 9 103 62 126 Q 25 69 84 58 Q 144 47 157 240 Z", 5),
                   patch(2, honey, "M 99 145 C 22 75 118 42 112 112 Z", 5),
                   oval(2, blue, 91, 101, 12, 14, 4),
                   patch(2, honey, "M 105 190 C 30 205 18 123 67 146 Q 82 152 105 190 Z", 5),
                   oval(2, blue, 62, 163, 11, 12, 4)])
        p += [oval(2, mint, 160, 62, 34, 41), oval(2, honey, 160, 55, 19, 25, 4), oval(2, blue, 160, 55, 10, 12, 4)]
        p += pair([line(3, "M 143 254 L 143 282 L 125 288 M 143 282 L 153 289"),
                   patch(3, blue, "M 132 183 Q 68 211 93 258 Q 142 246 132 183 Z")])
        p += [patch(3, blue, "M 122 222 Q 137 160 124 147 Q 117 105 160 105 Q 203 105 196 147 Q 183 160 198 222 C 198 284 122 284 122 222 Z"),
              oval(4, sky, 160, 219, 26, 34, 5), patch(4, orange, "M 146 157 Q 160 144 174 157 L 160 173 Z", 4),
              line(5, "M 160 106 L 160 85 M 150 106 L 137 91 M 170 106 L 183 91", 4)]
        p += eyes(4, 144, 136, 8)
        p += pair([oval(5, honey, 135, 88, 6, 6, 3)])
        return lesson("peacock", "Indian Peacock", 0xFFDAB5, [teal, mint, blue, honey, sky, orange], [
            "Open the tail in a giant scalloped fan.", "Fill it with teardrops and oval eye spots.", "Stand a slim body between two wings.",
            "Add a belly, eyes and a diamond beak.", "Crown the head with short tipped feathers."
        ], p)
    }

    private static var flamingo: Design {
        var p = [line(1, "M 144 180 L 143 280 L 166 284 M 170 186 L 202 225 L 137 246 L 126 232", 8),
                 oval(1, coral, 143, 226, 8, 8, 4), oval(1, coral, 201, 225, 8, 8, 4),
                 patch(2, rose, "M 197 164 C 269 120 103 91 188 38 Q 233 12 253 61 L 233 87 Q 180 49 218 101 Q 290 186 187 204 Z"),
                 patch(3, rose, "M 221 154 Q 147 105 43 159 L 67 164 L 38 181 L 79 183 Q 109 231 194 204 Q 232 192 221 154 Z"),
                 patch(3, coral, "M 181 156 Q 153 124 66 172 Q 112 204 162 188 Q 193 183 181 156 Z", 5),
                 line(3, "M 100 188 L 124 169 M 124 192 L 147 173", 4),
                 patch(4, cream, "M 237 48 Q 289 51 272 104 L 250 121 Q 264 92 227 85 Z"),
                 patch(4, navy, "M 252 92 Q 268 81 277 87 Q 273 120 247 128 Z", 5),
                 oval(5, sky, 89, 281, 27, 11, 4), oval(5, sky, 212, 282, 26, 10, 4),
                 oval(5, honey, 72, 75, 35, 35), line(5, "M 26 75 L 16 75 M 72 27 L 72 17 M 105 42 L 112 35 M 39 42 L 32 35", 4)]
        p += eye(4, 217, 57, 8)
        return lesson("flamingo", "Caribbean Flamingo", 0xACF5E9, [rose, coral, cream, navy, honey, sky], [
            "Draw one straight leg and one folded leg.", "Loop an S-shaped neck into a round head.", "Add a plump body and a layered wing.",
            "Hook the beak down beside a tiny eye.", "Finish with ripples and a tropical sun."
        ], p)
    }

    private static var owl: Design {
        var p = [oval(1, cocoa, 160, 167, 107, 118)]
        p += pair([patch(2, rust, "M 85 140 Q 22 170 40 256 Q 105 216 85 140 Z"),
                   oval(2, honey, 123, 275, 24, 15, 5), line(2, "M 116 289 L 116 279 M 127 289 L 127 279", 4)])
        p += [patch(3, sand, "M 160 66 Q 128 34 68 30 L 75 77 C 5 176 128 175 160 208 C 192 175 315 176 245 77 L 252 30 Q 192 34 160 66 Z")]
        p += pair([oval(4, cream, 111, 121, 48, 47), oval(4, honey, 111, 121, 29, 30, 5),
                   line(5, "M 100 208 Q 110 227 122 210 M 129 233 Q 139 252 151 235", 4), twinkle(5, 32, 54, 18, honey)])
        p += eyes(4, 115, 123, 18)
        p += [patch(4, orange, "M 140 156 Q 160 139 180 156 L 160 186 Z", 5)]
        return lesson("owl", "Great Horned Owl", 0xBDBAFF, [cocoa, rust, honey, sand, cream, orange], [
            "Start with a big upright oval.", "Add two pointed wings and round feet.", "Shape a wide head with horn-like tufts.",
            "Nest circles for the eyes. Point the beak down.", "Mark little feather curves and night stars."
        ], p)
    }

    private static var macaw: Design {
        var p = [patch(2, blue, "M 176 155 Q 227 178 297 288 Q 214 277 169 210 Z"),
                 patch(2, coral, "M 149 194 L 261 301 Q 164 274 141 237 Z"),
                 patch(1, coral, "M 100 162 C 57 50 158 -5 196 64 Q 248 152 197 207 Q 138 247 100 162 Z"),
                 patch(3, cream, "M 93 81 Q 113 37 151 66 Q 175 104 114 129 Z"),
                 patch(3, navy, "M 79 107 L 117 99 Q 122 146 83 148 Z"),
                 patch(3, honey, "M 94 71 Q 26 75 41 143 Q 64 109 99 117 Z"),
                 patch(4, blue, "M 166 95 Q 263 97 277 220 Q 138 194 166 95 Z"),
                 patch(4, honey, "M 164 94 Q 225 90 255 156 Q 217 169 172 143 Z", 5),
                 patch(4, coral, "M 156 146 Q 141 63 196 90 Q 221 101 231 126 Q 216 149 194 129 Q 182 154 156 146 Z", 5),
                 line(5, "M 241 188 L 223 160 M 205 155 L 215 174 M 136 104 L 145 100 M 131 113 L 140 110", 4),
                 patch(5, cocoa, "M 20 238 L 156 197 L 165 217 L 25 264 Z"),
                 line(5, "M 108 231 Q 93 205 114 200 L 126 227 M 130 202 Q 147 185 153 217", 8)]
        p += eye(3, 125, 84, 10)
        return lesson("macaw", "Scarlet Macaw", 0x9EE7CB, [blue, coral, honey, navy, cream, cocoa], [
            "Lean an egg shape to the left.", "Taper two tail feathers to long points.", "Add a cheek patch, eye and curved beak.",
            "Layer three colours of wing feathers.", "Mark the feathers and grip a branch with toes."
        ], p)
    }

    private static var penguin: Design {
        var p = pair([oval(2, orange, 115, 266, 42, 23),
                      patch(2, navy, "M 90 159 Q 22 164 23 99 Q 70 107 97 130 Z")])
        p += [patch(1, navy, "M 160 36 C 70 36 83 97 67 180 Q 59 276 160 272 Q 261 276 253 180 C 237 97 250 36 160 36 Z"),
              patch(3, pearl, "M 160 85 C 128 49 88 82 108 144 Q 33 253 160 257 Q 287 253 212 144 C 232 82 192 49 160 85 Z"),
              patch(4, honey, "M 134 124 Q 160 106 186 124 L 160 144 Z", 5),
              patch(5, coral, "M 82 146 Q 160 167 238 146 Q 254 163 240 177 Q 160 197 80 177 Q 66 163 82 146 Z"),
              patch(5, coral, "M 178 181 L 210 174 L 225 230 L 192 237 Z", 5), line(5, "M 188 216 L 221 208 M 185 203 L 217 195", 5)]
        p += eyes(4, 128, 104, 10)
        p += pair([spot(rose, 125, 130, 12, 7), twinkle(5, 52, 214, 18, sky), twinkle(5, 77, 55, 15, pearl)])
        return lesson("penguin", "Emperor Penguin", 0xB6DFFF, [navy, orange, pearl, honey, sky, coral], [
            "Round the head into a pear-shaped body.", "Raise two flippers over big oval feet.", "Curve a heart-shaped face into the tummy.",
            "Add eyes and a little triangular beak.", "Wrap a striped scarf and sprinkle snow stars."
        ], p)
    }

    private static var hummingbird: Design {
        var p = [patch(2, blue, "M 124 191 Q 39 222 26 268 L 73 254 L 50 297 Q 122 268 142 217 Z"),
                 patch(2, teal, "M 180 149 Q 117 35 140 16 Q 218 57 204 141 Z"),
                 patch(1, mint, "M 81 238 Q 91 156 163 123 C 200 44 257 98 225 142 Q 184 237 81 238 Z"),
                 patch(3, lime, "M 96 236 Q 159 213 180 150 L 214 161 Q 178 231 96 236 Z", 5),
                 patch(3, berry, "M 167 134 Q 196 154 225 142 Q 207 183 172 185 Z", 5),
                 patch(3, navy, "M 226 109 L 301 78 L 230 123 Z", 4),
                 patch(4, teal, "M 161 161 Q 94 182 28 141 L 64 136 Q 29 107 22 77 L 64 93 Q 34 53 47 27 Q 140 60 161 161 Z"),
                 line(4, "M 64 93 L 121 131 M 64 136 L 111 148", 5),
                 patch(5, berry, "M 260 219 C 181 164 264 149 265 192 C 290 133 332 212 260 219 Z"),
                 line(5, "M 260 221 Q 244 246 264 286", 6),
                 patch(5, lime, "M 253 267 Q 208 270 205 231 Q 245 230 253 267 Z"),
                 patch(5, mint, "M 254 262 Q 258 228 301 234 Q 293 268 254 262 Z")]
        p += eye(3, 205, 112)
        return lesson("hummingbird", "Ruby Hummingbird", 0xFFDCB2, [blue, teal, mint, lime, berry, navy], [
            "Tilt a small round head into a slim body.", "Add a forked tail and an upright wing.", "Shape the belly, ruby throat, eye and bill.",
            "Spread the near wing into three long feathers.", "Grow a heart-shaped flower with two leaves."
        ], p)
    }

    private static var pelican: Design {
        var p = [patch(1, pearl, "M 106 165 Q 187 129 285 185 L 297 166 Q 303 257 170 251 Q 76 251 106 165 Z"),
                 patch(2, mist, "M 151 199 Q 181 151 271 204 Q 230 249 151 222 Z"),
                 line(2, "M 216 234 L 194 207 M 244 221 L 223 201", 4),
                 patch(3, pearl, "M 125 198 C 109 148 193 106 120 97 C 93 24 200 23 198 103 Q 195 160 159 206 Z"),
                 patch(4, orange, "M 24 123 L 160 105 C 142 199 47 207 24 123 Z"),
                 patch(4, honey, "M 158 109 Q 143 82 114 92 Q 43 106 19 131 Q 98 131 158 109 Z"),
                 line(5, "M 124 50 L 109 38 M 139 44 L 131 27", 5),
                 patch(5, sky, "M 35 241 Q 59 263 89 237 Q 126 268 163 240 Q 199 266 235 240 Q 254 260 280 245 C 274 295 40 295 35 241 Z"),
                 oval(5, ice, 67, 207, 11, 11, 4), oval(5, ice, 266, 115, 17, 18, 5)]
        p += eye(3, 149, 76, 11)
        return lesson("pelican", "White Pelican", 0xFFE7AE, [pearl, mist, orange, honey, sky, ice], [
            "Float a boat-shaped body with a raised tail.", "Fold a wing and mark feather tips.", "Bend the neck into a head with one eye.",
            "Hang a deep pouch under a long, flat bill.", "Add a tuft, a row of waves and bubbles."
        ], p)
    }

    private static var chameleon: Design {
        var p = [patch(1, teal, "M 43 244 L 293 221 L 295 243 L 42 266 Z"),
                 patch(2, mint, "M 155 177 C 118 226 27 255 18 179 C 11 123 99 129 85 175 Q 73 196 57 175 Q 73 148 45 166 C 26 203 89 214 111 149 Z"),
                 patch(2, leaf, "M 86 177 Q 141 44 227 144 Q 185 260 86 177 Z"),
                 patch(3, lime, "M 111 139 L 130 121 L 133 177 Z", 5), patch(3, lime, "M 153 109 L 176 110 L 161 161 Z", 5),
                 patch(3, lime, "M 226 188 L 181 71 Q 253 46 290 164 Q 269 203 226 188 Z"),
                 oval(4, mint, 231, 122, 34, 35), oval(4, honey, 231, 122, 21, 22, 4),
                 line(4, "M 249 164 Q 260 179 289 164"), dot(4, 275, 149, 4),
                 patch(5, leaf, "M 135 180 L 147 214 Q 184 235 135 246 Q 89 219 115 189 Z"),
                 patch(5, leaf, "M 193 169 L 221 213 Q 254 234 212 239 L 173 190 Z"),
                 line(5, "M 134 242 L 132 233 M 146 241 L 143 232 M 213 236 L 210 227 M 224 234 L 221 226", 4),
                 patch(5, lime, "M 65 99 Q 21 93 20 48 Q 65 56 65 99 Z")]
        p += eye(4, 237, 118, 12)
        return lesson("chameleon", "Veiled Chameleon", 0xFFD8A8, [mint, teal, leaf, lime, honey, orange], [
            "Tilt a sturdy branch across the page.", "Wind a curly tail into a domed back.", "Point two stripes down and add a tall head.",
            "Ring a giant eye and curve a smile.", "Grip the branch with toes and add a leaf."
        ], p)
    }

    private static var turtle: Design {
        var p = pair([patch(1, mint, "M 109 118 Q 25 74 16 202 Q 75 182 109 118 Z"),
                      patch(1, mint, "M 117 218 Q 64 234 66 284 Q 126 277 137 242 Z"),
                      line(4, "M 26 162 L 43 174 M 40 127 L 60 148 M 78 250 L 98 264", 4)])
        p += [oval(2, mint, 160, 72, 53, 48)]
        p += eyes(2, 134, 64, 10)
        p += [line(2, "M 144 77 Q 160 88 176 77", 4), oval(3, teal, 160, 182, 91, 94),
              oval(3, lime, 160, 182, 77, 80),
              patch(4, leaf, "M 160 131 L 202 154 L 202 207 L 160 232 L 118 207 L 118 154 Z")]
        p += pair([patch(4, lime, "M 160 102 L 160 131 L 118 154 L 97 136 Q 119 102 160 102 Z", 5),
                   patch(4, mint, "M 97 136 L 118 154 L 118 207 L 94 222 Q 71 181 97 136 Z", 5),
                   patch(4, lime, "M 94 222 L 118 207 L 160 232 L 160 262 Q 117 261 94 222 Z", 5),
                   oval(5, sky, 59, 70, 19, 19, 5), oval(5, ice, 36, 34, 10, 10, 4), spot(pearl, 54, 64, 5, 5)])
        return lesson("turtle", "Green Sea Turtle", 0xADE8FF, [mint, teal, lime, leaf, sky, ice], [
            "Sweep four flippers out like curved leaves.", "Give the turtle a small smiling head.", "Nest two ovals to make a shell rim.",
            "Join a hexagon to the rim. Mark the flippers.", "Blow two pairs of round bubbles."
        ], p)
    }

    private static var cobra: Design {
        var p = [patch(1, leaf, "M 44 277 C 59 210 148 254 192 208 Q 274 210 285 148 Q 312 226 239 248 Q 254 271 226 277 Z"),
                 oval(1, lime, 143, 235, 109, 32),
                 patch(2, teal, "M 139 244 C 128 191 31 182 64 87 C 84 19 222 19 244 88 C 266 163 182 191 175 244 Z"),
                 oval(3, honey, 102, 119, 26, 34), oval(3, honey, 209, 119, 26, 34),
                 patch(3, lime, "M 120 248 Q 136 169 111 111 L 190 109 Q 170 183 197 248 Q 156 265 120 248 Z"),
                 line(3, "M 124 177 Q 155 190 184 177 M 124 207 Q 157 220 188 207 M 121 233 Q 160 245 194 233", 4),
                 patch(4, leaf, "M 91 89 C 80 13 226 12 218 89 Q 216 135 155 135 Q 93 135 91 89 Z"),
                 line(5, "M 131 111 Q 156 126 179 111", 4), dot(5, 148, 101, 3), dot(5, 162, 101, 3),
                 patch(5, coral, "M 148 118 L 162 118 L 163 143 L 174 158 L 155 151 L 138 161 L 149 143 Z", 4)]
        p += eye(4, 121, 82, 12) + eye(4, 189, 82, 12)
        return lesson("cobra", "King Cobra", 0xFFE7AF, [leaf, lime, teal, honey, coral, sand], [
            "Pile up coils and lift the tail tip.", "Fan a wide hood above the coils.", "Spot the hood and stripe a long belly.",
            "Draw an oval head with two round eyes.", "Flick a forked tongue out from the smile."
        ], p)
    }

    private static var frog: Design {
        var p = [patch(1, teal, "M 132 236 L 64 287 C 150 327 347 278 282 223 C 221 170 -4 200 30 264 Z")]
        p += pair([oval(2, leaf, 86, 204, 49, 42)])
        p += [oval(2, lime, 160, 195, 75, 58), oval(2, cream, 160, 206, 45, 37, 5)]
        p += pair([patch(3, leaf, "M 104 172 L 131 177 L 129 233 Q 157 263 125 253 Q 117 277 102 253 Q 71 259 99 232 Z")])
        p += [oval(4, leaf, 160, 128, 99, 60)]
        p += pair([oval(4, leaf, 102, 88, 45, 46), oval(4, coral, 102, 88, 32, 33, 5),
                   spot(rose, 94, 139, 16, 8), dot(5, 151, 127, 3)])
        p += eyes(5, 105, 88, 17)
        p += [line(5, "M 114 143 Q 160 189 206 143"), twinkle(5, 39, 114, 20, honey), twinkle(5, 270, 46, 16, honey)]
        return lesson("frog", "Red-Eyed Tree Frog", 0xADEBFA, [leaf, lime, cream, teal, coral, honey], [
            "Cut a wedge out of an oval lily pad.", "Set two round knees beside a plump belly.", "Stretch front legs down to three bumpy toes.",
            "Top a wide head with two big eye rings.", "Add shiny pupils, nostrils, a grin and stars."
        ], p)
    }

    private static var axolotl: Design {
        var p = [patch(1, rose, "M 141 231 Q 234 209 285 151 C 327 247 232 310 144 265 Z"),
                 patch(1, pink, "M 152 240 Q 243 235 277 192 Q 272 264 163 268 Z", 5),
                 oval(2, pink, 160, 207, 57, 72), oval(2, cream, 160, 215, 37, 48, 5)]
        p += pair([patch(3, pink, "M 116 171 Q 95 191 65 182 L 68 198 L 53 205 L 69 214 Q 106 224 127 200 Z"),
                   patch(3, pink, "M 132 235 Q 86 234 83 274 L 97 271 L 104 284 L 113 268 Q 147 270 132 235 Z"),
                   patch(4, coral, "M 86 150 Q 51 171 23 140 L 60 125 Q 24 118 15 77 L 64 93 Q 27 65 49 23 Q 93 50 99 102 Z"),
                   line(4, "M 58 57 L 89 105 M 44 101 L 78 115 M 48 142 L 76 136", 4)])
        p += [oval(5, pink, 160, 114, 100, 65), line(5, "M 139 132 Q 160 154 181 132", 5),
              oval(5, sky, 208, 26, 14, 14, 4), oval(5, sky, 44, 260, 17, 17, 5)]
        p += eyes(5, 105, 111, 12)
        p += pair([spot(rose, 105, 137, 16, 8)])
        return lesson("axolotl", "Mexican Axolotl", 0xB9F0EF, [pink, rose, cream, coral, sky, violet], [
            "Sweep a double curve around the tail fin.", "Place a little oval belly on the body.", "Wave four short legs with pointed toes.",
            "Fan out three feathery gills on each side.", "Draw a wide smiling face and two bubbles."
        ], p)
    }

    private static var orca: Design {
        var p = [patch(2, navy, "M 113 116 Q 184 77 176 30 Q 231 63 196 143 Z"),
                 patch(2, navy, "M 229 200 Q 230 130 298 119 Q 297 151 268 174 Q 312 190 302 238 Q 268 208 229 224 Z"),
                 patch(1, navy, "M 245 181 C 121 4 -8 146 30 203 Q 86 272 244 219 L 264 190 Z"),
                 patch(3, pearl, "M 29 199 Q 65 205 89 190 Q 121 182 158 202 Q 195 223 244 219 Q 86 272 29 199 Z", 5),
                 patch(3, pearl, "M 101 151 Q 109 113 164 138 Q 147 169 101 151 Z", 5),
                 patch(4, slate, "M 119 188 Q 177 193 188 274 Q 126 275 119 188 Z"),
                 line(4, "M 33 190 Q 57 196 69 181", 4),
                 oval(5, sky, 54, 86, 17, 17, 5), oval(5, ice, 85, 49, 11, 11, 4),
                 oval(5, sky, 240, 88, 19, 19, 5), spot(pearl, 234, 83, 6, 6), spot(pearl, 49, 81, 5, 5)]
        p += eye(4, 80, 161, 11)
        return lesson("orca", "Orca", 0x80DFE2, [navy, pearl, slate, sky, ice, teal], [
            "Arch a smooth body from nose to tail.", "Add a tall dorsal fin and a split tail.", "Curve in a pale belly and an eye patch.",
            "Sweep a flipper down and add a happy face.", "Float three bubbles above the orca."
        ], p)
    }

    private static var octopus: Design {
        var p = pair([
            patch(1, violet, "M 128 153 Q 61 199 36 122 C 3 114 9 228 121 203 Z"),
            patch(1, violet, "M 135 175 C 78 153 28 216 36 246 C 48 278 64 211 135 221 Z"),
            patch(2, lilac, "M 152 153 C 72 163 37 275 97 278 Q 121 275 102 249 Q 98 223 156 212 Z"),
            patch(2, lilac, "M 160 168 C 135 191 89 289 138 297 Q 169 293 141 270 Q 137 247 160 225 Z")
        ])
        p += [patch(3, lilac, "M 160 32 C 39 32 51 209 160 210 C 269 209 281 32 160 32 Z"),
              oval(4, plum, 160, 166, 16, 18, 5), oval(4, rose, 160, 169, 7, 8, 3)]
        p += eyes(4, 117, 129, 14)
        p += pair([spot(rose, 106, 157, 16, 8), oval(5, pink, 93, 220, 7, 7, 3), oval(5, pink, 83, 240, 6, 6, 3),
                   oval(5, sky, 42, 78, 16, 16, 5), oval(5, sky, 77, 42, 9, 9, 4)])
        return lesson("octopus", "Common Octopus", 0x9DECE7, [violet, lilac, plum, rose, pink, sky], [
            "Curl two pairs of arms out to the sides.", "Draw four more wavy arms below them.", "Round a big head over the arm ends.",
            "Draw shiny eyes and a little O mouth.", "Dot the arms with suckers and add bubbles."
        ], p)
    }

    private static var clownfish: Design {
        var p = [patch(2, coral, "M 95 115 Q 104 44 163 68 Q 222 54 230 115 Z"),
                 patch(2, coral, "M 135 208 Q 173 294 217 201 Z"),
                 patch(2, orange, "M 227 157 Q 306 62 292 147 Q 315 216 284 219 L 227 184 Z"),
                 patch(1, orange, "M 22 161 C 39 81 161 54 246 141 L 246 187 C 152 260 39 242 22 161 Z"),
                 patch(3, pearl, "M 84 99 Q 102 90 126 90 Q 89 159 131 230 L 92 227 Q 56 164 84 99 Z"),
                 patch(3, pearl, "M 153 92 Q 177 96 197 106 Q 171 158 197 214 Q 174 225 156 228 Q 122 165 153 92 Z"),
                 patch(3, pearl, "M 224 123 L 246 141 L 246 187 L 224 203 Q 202 163 224 123 Z"),
                 patch(4, coral, "M 113 163 Q 193 126 169 192 Q 146 205 113 163 Z"),
                 line(4, "M 144 174 L 159 180 M 252 156 L 275 140 M 253 174 L 278 192 M 30 180 Q 52 192 61 175", 4),
                 oval(5, sky, 51, 65, 20, 20, 5), oval(5, ice, 88, 40, 10, 10, 4), oval(5, mint, 208, 264, 17, 17, 5)]
        p += eye(4, 53, 148, 12)
        return lesson("clownfish", "Reef Clownfish", 0x9EE6FC, [coral, orange, pearl, sky, ice, mint], [
            "Make a sideways oval with a flat tail end.", "Add frilly fins and a fan-shaped tail.", "Bend three thick stripes around the body.",
            "Draw a side fin, a shiny eye and a smile.", "Scatter bubbles of three different sizes."
        ], p)
    }

    private static var jellyfish: Design {
        var p = pair([patch(1, coral, "M 89 128 C 30 180 109 214 53 246 Q 46 267 70 263 C 145 227 67 178 118 150 Z"),
                      patch(1, rose, "M 133 127 C 73 202 156 203 112 273 Q 118 305 142 281 C 188 214 104 197 156 149 Z")])
        p += [patch(2, lilac, "M 39 150 C 38 -10 282 -10 281 150 Q 160 193 39 150 Z"),
              patch(3, pink, "M 39 137 Q 77 163 160 142 Q 243 163 281 137 Q 295 182 239 168 Q 222 196 186 172 Q 160 200 134 172 Q 98 196 81 168 Q 25 182 39 137 Z"),
              line(4, "M 142 113 Q 160 133 178 113")]
        p += eyes(4, 104, 100, 12)
        p += pair([spot(rose, 88, 123, 14, 8), oval(5, pink, 128, 60, 13, 9, 4),
                   oval(5, sky, 32, 76, 17, 17, 5), oval(5, ice, 63, 34, 9, 9, 4)])
        return lesson("jellyfish", "Moon Jellyfish", 0x92E4F6, [coral, rose, lilac, pink, sky, ice], [
            "Wave four long tentacles like ribbons.", "Top them with a wide rounded bell.", "Trim the bell with a frilly edge.",
            "Add eyes and a gentle smile.", "Decorate the dome with spots and add bubbles."
        ], p)
    }

    private static var shark: Design {
        var p = [patch(2, slate, "M 95 113 Q 132 93 141 41 Q 180 53 181 126 Z"),
                 patch(2, blue, "M 232 155 Q 279 119 298 69 L 278 162 Q 285 194 299 221 Q 247 213 233 187 Z"),
                 patch(1, sky, "M 24 179 C 35 73 174 74 254 154 L 254 186 Q 121 277 24 179 Z"),
                 patch(3, pearl, "M 24 179 Q 106 151 254 186 Q 121 277 24 179 Z", 5),
                 patch(3, blue, "M 128 181 Q 199 188 203 272 Q 142 251 128 181 Z"),
                 patch(4, coral, "M 53 177 L 116 171 Q 94 230 53 177 Z", 5),
                 patch(4, pearl, "M 60 176 L 112 172 L 102 187 L 94 178 L 84 190 L 74 179 L 69 187 Z", 3),
                 line(5, "M 135 134 Q 128 148 132 156 M 148 136 Q 141 150 145 158 M 161 138 Q 154 152 158 160", 4),
                 oval(5, ice, 63, 71, 16, 16, 4), oval(5, sky, 30, 104, 16, 16, 4)]
        p += eye(5, 87, 141, 13)
        return lesson("shark", "Great White Shark", 0xA7EDE0, [slate, blue, sky, pearl, coral, ice], [
            "Curve a sleek body to a pointed nose.", "Add a high fin and a forked tail.", "Sweep out a belly and a long side fin.",
            "Zigzag teeth across a wide grin.", "Add one eye, three gill slits and bubbles."
        ], p)
    }

    private static var seahorse: Design {
        var p = [patch(2, coral, "M 140 119 Q 94 102 84 130 L 97 146 L 79 168 L 127 182 Z"),
                 patch(2, coral, "M 116 111 L 87 87 L 119 77 L 97 52 L 131 55 L 133 21 L 161 42 L 183 19 L 191 68 Z"),
                 patch(1, orange, "M 152 81 C 69 143 129 225 169 234 C 227 258 115 320 111 256 Q 136 269 146 245 C 129 218 79 249 98 282 C 134 330 242 291 213 213 Q 194 150 203 106 Z"),
                 patch(3, honey, "M 180 127 Q 232 140 212 219 Q 152 222 155 164 Z"),
                 line(3, "M 171 144 L 204 151 M 161 162 L 216 175 M 159 190 L 216 196", 4),
                 patch(4, orange, "M 125 105 C 100 19 213 25 215 81 L 259 87 L 255 118 L 208 109 Q 150 142 125 105 Z"),
                 oval(4, coral, 256, 102, 11, 19, 5), line(4, "M 177 104 Q 188 115 199 104", 4),
                 oval(5, honey, 175, 77, 23, 23, 5), oval(5, sky, 51, 101, 16, 16, 5),
                 oval(5, mint, 263, 211, 18, 19, 5), oval(5, sky, 283, 170, 10, 10, 4)]
        p += eye(5, 180, 77, 12)
        return lesson("seahorse", "Yellow Seahorse", 0xAFF0FE, [coral, orange, honey, sky, mint, teal], [
            "Curl a tall S shape into a spiral tail.", "Add a frilly fin and a spiky crown.", "Round the belly and stripe it.",
            "Stretch a tube snout from a smiling head.", "Ring a bright eye and scatter bubbles."
        ], p)
    }

    private static var crab: Design {
        var p = pair([line(1, "M 90 181 L 46 172 L 19 196 M 86 200 L 48 206 L 24 236 M 93 220 L 65 235 L 55 265 M 97 172 L 64 132", 10),
                      patch(2, orange, "M 58 148 Q 2 140 22 70 L 56 105 L 75 54 Q 122 90 77 144 Z"),
                      line(2, "M 56 105 L 52 118", 5)])
        p += [oval(3, coral, 160, 192, 97, 60), oval(3, orange, 160, 224, 52, 23, 5)]
        p += pair([line(4, "M 128 147 L 123 119", 9), oval(4, cream, 122, 108, 24, 26),
                   spot(rose, 99, 185, 15, 8), oval(5, sky, 117, 40, 17, 17, 5), twinkle(5, 95, 271, 15, honey)])
        p += eyes(4, 125, 108, 12)
        p += [line(5, "M 135 171 Q 160 204 185 171"), line(5, "M 119 226 Q 160 237 201 226", 4)]
        return lesson("crab", "Red Rock Crab", 0x93EAD9, [coral, orange, cream, sky, honey, rose], [
            "Bend three legs and a raised arm on each side.", "Open two giant claws with V-shaped cuts.", "Draw a wide shell with an oval belly.",
            "Perch two big eyes on short stalks.", "Add a grin, belly curve, bubbles and stars."
        ], p)
    }

    private static var narwhal: Design {
        var p = [patch(2, honey, "M 154 103 L 292 21 L 181 130 Z"),
                 line(2, "M 186 85 L 199 110 M 211 70 L 220 92 M 236 55 L 241 71 M 257 43 L 260 51", 4),
                 patch(2, violet, "M 98 229 Q 70 154 19 181 L 55 217 Q 14 226 23 273 Q 67 243 105 259 Z"),
                 patch(1, lilac, "M 65 227 C 76 149 96 87 170 91 C 279 96 304 275 81 252 Z"),
                 patch(3, ice, "M 85 252 Q 120 247 155 220 Q 193 186 247 192 Q 222 266 85 252 Z", 5),
                 patch(3, violet, "M 173 208 Q 154 285 106 284 Q 112 232 173 208 Z"),
                 oval(4, pink, 130, 138, 19, 15, 4), oval(4, pink, 100, 172, 11, 9, 4),
                 line(4, "M 201 171 Q 212 188 229 168", 4), spot(rose, 171, 183, 15, 8),
                 twinkle(5, 51, 94, 24, honey), twinkle(5, 155, 44, 18, pink),
                 oval(5, sky, 267, 248, 20, 20, 5)]
        p += eye(4, 182, 155, 13)
        return lesson("narwhal", "Arctic Narwhal", 0xAFF6E0, [lilac, honey, violet, ice, pink, sky], [
            "Round a whale body up from the tail.", "Stripe a long tusk and fan the tail.", "Add a pale belly and a teardrop flipper.",
            "Draw spots, one eye and a smile.", "Scatter sparkling stars and a bubble."
        ], p)
    }

    private static var manta: Design {
        var p = [patch(1, navy, "M 152 189 Q 190 288 100 293 Q 168 276 138 185 Z", 5),
                 patch(2, blue, "M 160 88 Q 86 103 16 70 Q 18 179 145 224 L 175 224 Q 302 179 304 70 Q 234 103 160 88 Z")]
        p += pair([patch(3, sky, "M 123 121 Q 81 132 34 100 Q 41 163 137 191 Z"),
                   patch(3, mint, "M 132 134 Q 67 89 119 33 Q 112 81 151 91 Z"),
                   oval(5, ice, 69, 218, 16, 16, 5), oval(5, sky, 41, 247, 9, 9, 4)])
        p += [patch(4, ice, "M 160 90 C 74 91 94 185 160 222 C 226 185 246 91 160 90 Z"),
              line(4, "M 145 148 Q 160 164 175 148", 4)]
        p += eyes(4, 128, 128)
        p += pair([line(5, "M 129 166 L 144 171 M 136 179 L 149 183", 4), spot(rose, 126, 149, 10, 6)])
        return lesson("manta", "Giant Manta Ray", 0x9DEADB, [navy, blue, sky, mint, ice, teal], [
            "Curl a fine tail like a hook.", "Spread two enormous triangular fins.", "Add wing patches and two curved horns.",
            "Fit a smiling face inside a shield-shaped belly.", "Draw gill marks and floating bubbles."
        ], p)
    }

    private static var bee: Design {
        var p = [patch(2, navy, "M 68 171 L 18 211 L 79 211 Z"),
                 patch(2, ice, "M 125 135 C 141 -58 288 42 152 144 Z"),
                 patch(2, sky, "M 111 137 C -31 103 64 -33 139 129 Z"),
                 oval(1, honey, 143, 180, 99, 68),
                 patch(3, navy, "M 80 127 Q 91 119 113 115 Q 84 174 118 246 Q 95 243 80 232 Q 50 177 80 127 Z", 5),
                 patch(3, navy, "M 144 112 Q 163 111 180 118 Q 163 182 186 241 Q 169 248 150 248 Q 116 179 144 112 Z", 5),
                 line(4, "M 214 119 Q 201 82 227 68 M 248 123 Q 252 92 275 90"),
                 oval(4, coral, 227, 68, 16, 16, 4), oval(4, coral, 275, 90, 14, 14, 4), oval(4, honey, 225, 168, 65, 63),
                 line(5, "M 213 186 Q 228 209 247 184"), spot(rose, 194, 179, 13, 7), spot(rose, 267, 179, 13, 7),
                 line(5, "M 112 249 L 100 267 L 89 266 M 151 249 L 145 272 L 135 272 M 188 242 L 197 262 L 187 268", 6)]
        p += eye(5, 201, 155, 10) + eye(5, 255, 155, 10)
        return lesson("bee", "Honey Bee", 0xFFDCE7, [honey, ice, sky, navy, coral, rose], [
            "Start with a wide oval body.", "Add a tiny stinger and two tall wings.", "Wrap two curved stripes around the body.",
            "Top a round head with two feelers.", "Finish a smile, bright eyes and bent legs."
        ], p)
    }

    private static var ladybug: Design {
        var p = pair([line(1, "M 82 122 L 49 105 L 45 85 M 69 170 L 34 167 L 25 182 M 77 222 L 52 240 L 52 258", 8),
                      line(2, "M 135 67 Q 130 30 105 29"), oval(2, honey, 103, 29, 12, 12, 5)])
        p += [oval(1, navy, 160, 194, 96, 96), oval(2, navy, 160, 94, 68, 54)]
        p += pair([oval(2, pearl, 128, 80, 19, 18, 4),
                   patch(3, coral, "M 160 131 C 92 70 5 192 114 275 Q 167 231 160 131 Z"),
                   oval(4, plum, 105, 154, 17, 18, 4), oval(4, plum, 122, 212, 19, 20, 4),
                   patch(5, lime, "M 66 282 Q 13 297 17 251 Q 59 245 66 282 Z", 5), line(5, "M 66 282 L 38 265", 4)])
        p += eyes(2, 131, 80, 10)
        p += [line(5, "M 150 104 Q 160 115 170 104", 4)]
        return lesson("ladybug", "Four-Spot Ladybug", 0x94EACD, [navy, honey, pearl, coral, plum, lime], [
            "Set a round body on six jointed legs.", "Add a head with oval eyes and feelers.", "Open the wing cases like two curved doors.",
            "Give each wing two round spots.", "Add a smile and a leaf on each side."
        ], p)
    }

    private static var dragonfly: Design {
        var p = [patch(1, teal, "M 139 133 L 181 133 Q 171 296 160 296 Q 149 296 139 133 Z")]
        p += pair([patch(2, sky, "M 153 126 C 92 44 14 29 18 77 Q 17 111 153 142 Z"),
                   patch(2, mint, "M 151 133 C 41 138 5 188 42 213 Q 78 232 151 149 Z"),
                   patch(3, ice, "M 61 67 Q 68 90 44 104 Q 15 90 18 71 Q 25 43 61 67 Z", 4),
                   patch(3, ice, "M 51 164 Q 80 175 78 209 Q 22 231 30 186 Z", 4),
                   line(3, "M 52 92 L 118 119 M 70 181 L 122 152", 4)])
        p += [oval(4, teal, 160, 129, 25, 50), oval(4, lime, 160, 77, 44, 37),
              line(5, "M 148 90 Q 160 104 172 90 M 144 195 L 176 195 M 147 221 L 173 221 M 150 248 L 170 248", 4)]
        p += pair([oval(4, honey, 133, 63, 23, 24), twinkle(5, 85, 263, 21, honey)])
        p += eyes(4, 137, 64, 13)
        return lesson("dragonfly", "Darner Dragonfly", 0xD7CEFF, [teal, sky, mint, ice, lime, honey], [
            "Taper a long tail to a round tip.", "Spread four narrow wings like petals.", "Cap each wing and draw a fine vein.",
            "Add a slim body, head and giant eyes.", "Stripe the tail. Add a grin and stars."
        ], p)
    }

    private static var snail: Design {
        var p = [patch(1, mint, "M 20 239 Q 82 206 177 210 C 205 208 186 108 245 123 C 302 145 280 264 215 264 Q 49 266 20 239 Z"),
                 line(2, "M 220 140 L 205 85 M 254 137 L 272 80", 9),
                 oval(2, cream, 199, 75, 25, 26), oval(2, cream, 277, 67, 25, 26),
                 oval(3, coral, 114, 152, 86, 85),
                 patch(4, honey, "M 120 231 C -10 210 42 57 137 87 C 214 110 180 214 115 201 C 53 187 80 111 125 130 C 158 142 134 182 114 163 Q 109 146 99 161 C 96 186 153 205 155 150 C 153 87 49 97 63 167 Q 71 209 120 231 Z", 5),
                 line(5, "M 222 162 Q 239 186 255 161", 5), spot(rose, 257, 182, 11, 6),
                 oval(5, teal, 211, 235, 18, 15, 4), oval(5, teal, 243, 211, 16, 16, 4), twinkle(5, 74, 37, 17, honey)]
        p += eye(2, 204, 74, 13) + eye(2, 274, 66, 13)
        return lesson("snail", "Garden Snail", 0xFFD9EB, [mint, cream, coral, honey, teal, rose], [
            "Lift the head from a long flowing foot.", "Balance round eyes on two stalks.", "Rest a big circular shell on the back.",
            "Curl a thick spiral inside the shell.", "Add a smile, two spots and a sparkle."
        ], p)
    }

    private static var spider: Design {
        var p = [line(1, "M 160 15 L 160 102 M 69 22 L 160 75 L 251 22 M 115 49 Q 141 40 160 26 Q 179 40 205 49", 4)]
        p += pair([line(2, "M 100 149 L 64 79 L 32 115 M 96 172 L 54 140 L 16 180 M 94 191 L 45 204 L 29 249 M 109 214 L 78 255 L 93 285", 10),
                   oval(2, orange, 64, 79, 16, 16, 4), oval(2, orange, 54, 140, 16, 16, 4),
                   oval(2, orange, 45, 204, 16, 16, 4), oval(2, orange, 78, 255, 16, 16, 4)])
        p += [oval(3, violet, 160, 163, 86, 85), oval(3, lilac, 160, 198, 83, 60),
              patch(4, rose, "M 160 139 C 102 105 145 81 160 111 C 175 81 218 105 160 139 Z", 4),
              line(5, "M 139 223 Q 160 247 181 223", 5)]
        p += pair([oval(4, pearl, 125, 186, 27, 29, 5), twinkle(5, 115, 93, 12, honey)])
        p += eyes(5, 129, 186, 15)
        return lesson("spider", "Jumping Spider", 0xFFDEAD, [orange, violet, lilac, rose, pearl, honey], [
            "Hang a silk thread from a tiny web.", "Bend eight legs at round joints.", "Overlap an oval face on a round body.",
            "Draw a heart above two big eye circles.", "Add shiny pupils, a smile and stars."
        ], p)
    }

    private static var grasshopper: Design {
        var p = [patch(1, leaf, "M 25 166 Q 123 126 237 157 L 241 212 Q 110 233 25 166 Z"),
                 line(1, "M 83 178 L 77 197 M 114 185 L 108 208 M 147 189 L 141 215", 4),
                 line(2, "M 212 202 L 188 249 L 218 249 M 242 192 L 264 246 L 287 245", 7),
                 patch(2, teal, "M 108 110 L 87 124 L 61 242 L 80 242 Z"),
                 patch(3, lime, "M 207 185 Q 137 185 32 131 Q 181 108 207 185 Z"),
                 patch(3, mint, "M 151 193 Q 44 91 104 96 Q 138 94 183 177 Q 179 209 151 193 Z"),
                 line(4, "M 225 122 Q 202 55 158 51 M 249 115 Q 255 53 295 48"),
                 oval(4, honey, 156, 50, 16, 16, 4), oval(4, honey, 295, 47, 16, 16, 4),
                 oval(4, lime, 242, 147, 50, 55), oval(5, cream, 249, 133, 24, 25, 5),
                 line(5, "M 246 172 Q 263 191 282 171 M 61 241 L 34 242 M 109 131 L 145 169", 5)]
        p += eye(5, 254, 134, 13)
        return lesson("grasshopper", "Meadow Grasshopper", 0xFFE7AA, [leaf, teal, lime, mint, honey, cream], [
            "Stripe a body that tapers at the tail.", "Set two front legs beside a long back shin.", "Fold a wing under a powerful bent thigh.",
            "Curve two long feelers above the head.", "Add a big eye, a grin and leg details."
        ], p)
    }
}
