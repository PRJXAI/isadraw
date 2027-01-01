import SwiftUI

// Small, hand-drawn studies. Each lesson builds from the back of the scene forward.
enum ArtMuseum {
    static let designs: [Design] = [
        starryNight, greatWave, monaLisa, footbridge, pearl, sunflowers,
        composition, catAndBird, scream, blueHorse, tableau,
        sleepingGypsy, sunrise, adele, boatingParty, apples, bedroom
    ]

    private static var starryNight: Design {
        let (lemon, gold, ice, blue, pine, clay) = (0xFFEE84, 0xFFAE36, 0x95E3F7, 0x5377DF, 0x126065, 0xF57C51)
        return Design(id: "masters-starry-night", title: "The Starry Night", topic: .museum,
            paper: 0x234796, palette: [lemon, gold, ice, blue, pine, clay], steps: [
                "Draw a crescent in a circle and scatter stars.",
                "Curl a long ribbon of wind into a spiral.",
                "Stack two rolling hills under the sky.",
                "Add a village with a tall church steeple.",
                "Grow a wavy cypress tree up the left side."
            ], parts: [
                oval(1, gold, 261, 55, 39, 39, 4),
                patch(1, lemon, "M 260 25 C 219 27 222 90 266 84 Q 289 80 291 57 Q 258 72 260 25 Z", 4),
                oval(1, lemon, 40, 37, 15, 15, 4), oval(1, gold, 103, 26, 10, 10, 4),
                oval(1, lemon, 176, 39, 19, 19, 4), oval(1, gold, 288, 134, 12, 12, 4),
                twinkle(1, 200, 154, 17, lemon), twinkle(1, 33, 155, 16, lemon),
                patch(2, ice, "M 13 106 C 66 44 175 40 170 100 C 167 144 99 138 107 102 C 111 83 142 84 139 103 C 123 95 125 116 141 111 C 171 99 137 52 65 111 C 40 130 21 128 13 106 Z", 4),
                patch(2, ice, "M 96 149 C 173 174 180 61 236 94 C 267 114 242 151 218 132 C 211 122 223 110 228 121 C 245 105 205 96 181 142 Q 151 194 96 149 Z", 4),
                shine(lemon, "M 17 83 Q 77 37 135 48 M 143 185 Q 174 185 190 166 M 255 103 Q 269 126 250 140", 3),
                patch(3, blue, "M 11 219 Q 58 174 112 201 C 175 226 202 156 250 180 Q 283 186 309 161 L 309 305 L 11 305 Z", 5),
                patch(3, pine, "M 11 235 Q 66 206 148 227 Q 244 249 309 200 L 309 305 L 11 305 Z", 5),
                patch(4, ice, "M 116 285 L 116 257 L 176 257 L 176 285 Z", 4),
                patch(4, ice, "M 224 279 L 224 245 L 275 245 L 275 279 Z", 4),
                patch(4, clay, "M 106 258 L 136 235 L 166 235 L 184 258 Z", 4),
                patch(4, gold, "M 211 246 L 238 223 L 267 223 L 287 246 Z", 4),
                patch(4, lemon, "M 166 293 L 166 247 L 177 238 L 177 222 L 197 222 L 197 238 L 214 247 L 214 293 Z", 4),
                patch(4, clay, "M 171 223 L 187 175 L 203 223 Z", 4),
                line(4, "M 185 292 L 185 270 Q 193 259 200 270 L 200 292 M 130 270 L 138 270 M 249 260 L 257 260", 5),
                patch(5, pine, "M 36 305 C 10 270 40 236 39 189 Q 57 202 57 224 C 73 170 41 143 79 64 C 72 131 105 130 91 193 Q 107 182 111 159 C 129 209 90 234 120 267 L 138 305 Z", 5),
                line(5, "M 83 283 C 58 236 95 208 75 153 M 57 281 Q 45 259 56 239", 4),
                shine(ice, "M 223 205 Q 263 212 292 190", 3)
            ], showConstruction: true, artist: "Vincent van Gogh")
    }

    private static var greatWave: Design {
        let (foam, mist, cyan, sea, navy, wood) = (0xFFFBEC, 0xBEDDEC, 0x68D4DF, 0x267DAF, 0x304887, 0xEBAB5C)
        return Design(id: "masters-great-wave", title: "The Great Wave", topic: .museum,
            paper: 0xFFDFAF, palette: [foam, mist, cyan, sea, navy, wood], steps: [
                "Draw Mount Fuji with a snowy cap.",
                "Sweep a giant wave up and over like a hook.",
                "Follow the curve with stripes of water.",
                "Curl the foam into little claws and drops.",
                "Tuck long boats between the waves."
            ], parts: [
                patch(1, navy, "M 145 241 Q 208 218 240 162 L 257 162 Q 273 204 307 224 L 307 242 Z", 4),
                patch(1, foam, "M 213 198 L 240 162 L 257 162 L 280 204 L 259 189 L 258 206 L 244 188 L 228 207 L 233 187 Z", 4),
                patch(2, sea, "M 11 151 C 33 51 115 18 179 55 Q 215 72 220 119 C 159 56 96 136 141 203 Q 185 276 309 210 L 309 304 L 11 304 Z", 5),
                patch(3, navy, "M 11 182 C 55 146 55 51 149 64 C 76 74 75 198 139 246 Q 83 226 71 158 Q 54 215 11 235 Z", 4),
                patch(3, cyan, "M 108 108 C 83 185 154 281 283 229 C 224 283 66 269 108 108 Z", 4),
                patch(4, foam, "M 11 147 C 38 116 36 63 89 47 Q 78 39 80 29 Q 99 41 114 34 Q 134 14 150 29 Q 138 28 137 36 C 183 23 232 63 231 92 Q 265 101 249 131 Q 242 111 229 113 Q 243 135 218 148 Q 221 123 204 120 Q 207 141 191 144 Q 197 110 163 112 Q 178 98 197 104 Q 182 75 147 86 Q 158 69 171 70 Q 129 47 103 83 Q 101 71 109 64 Q 82 66 77 99 Q 64 92 65 86 Q 56 136 11 164 Z", 4),
                oval(4, mist, 269, 91, 8, 8, 3), oval(4, foam, 247, 56, 6, 6, 3),
                oval(4, foam, 159, 143, 8, 9, 3), oval(4, mist, 182, 170, 6, 6, 3),
                patch(5, wood, "M 143 190 Q 206 232 300 208 C 246 255 161 240 143 190 Z", 4),
                line(5, "M 174 209 L 183 201 L 189 215 L 199 205 L 208 219 L 220 211 L 227 221", 4),
                patch(5, navy, "M 11 231 Q 62 192 115 245 Q 220 296 309 231 L 309 304 L 11 304 Z", 4),
                patch(5, mist, "M 11 232 Q 47 194 91 217 Q 130 229 132 259 Q 111 239 91 239 Q 95 246 91 256 Q 60 214 11 255 Z", 4),
                patch(5, wood, "M 65 259 Q 150 289 275 262 Q 180 330 65 259 Z", 4),
                shine(foam, "M 18 204 Q 54 171 66 128 M 74 93 Q 47 163 18 173 M 112 146 Q 120 181 131 194 M 25 282 Q 51 269 76 288", 3)
            ], showConstruction: true, artist: "Katsushika Hokusai")
    }

    private static var monaLisa: Design {
        let (mist, hill, lake, hair, skin, dress) = (0xF9D995, 0x7CBA95, 0x6CBCCB, 0x633C41, 0xF5B079, 0x265765)
        return Design(id: "masters-mona-lisa", title: "Mona Lisa", topic: .museum,
            paper: 0xFFE7AB, palette: [mist, hill, lake, hair, skin, dress], steps: [
                "Zigzag distant peaks above a winding river.",
                "Shape a tall arch of wavy hair.",
                "Add sloping shoulders and a square neckline.",
                "Round the face and part the hair.",
                "Draw calm eyes and a tiny curved smile.",
                "Rest one hand gently over the other."
            ], parts: [
                patch(1, hill, "M 12 125 L 42 67 L 52 89 L 76 54 L 131 145 L 211 110 L 245 52 L 265 84 L 287 41 L 308 95 L 308 298 L 12 298 Z", 4),
                patch(1, lake, "M 12 137 Q 55 105 132 133 L 308 107 L 308 146 Q 285 157 259 153 Q 294 175 308 209 L 308 236 L 12 232 L 12 198 Q 33 171 74 159 Q 29 164 12 151 Z", 4),
                patch(2, hair, "M 64 220 C 42 177 82 164 75 107 C 67 5 186 1 217 49 C 252 92 224 118 248 156 Q 278 199 238 234 Z", 5),
                patch(3, dress, "M 30 302 Q 20 224 59 203 L 114 174 L 185 170 L 256 193 Q 306 208 291 302 Z", 5),
                patch(3, skin, "M 90 190 Q 130 181 126 137 L 181 136 Q 174 175 210 187 L 184 217 L 108 217 Z", 4),
                line(3, "M 69 207 L 97 230 L 190 230 L 228 196 M 63 221 L 77 255 M 237 225 L 219 266", 4),
                patch(4, skin, "M 87 100 Q 84 61 134 43 C 142 74 202 64 198 104 Q 193 153 148 165 C 119 173 91 142 87 100 Z", 5),
                patch(4, hair, "M 134 43 C 173 84 214 73 199 140 Q 186 177 218 210 Q 197 222 212 249 C 206 226 255 212 231 164 Q 215 141 219 108 Q 222 53 173 38 Q 153 32 134 43 Z", 4),
                line(4, "M 108 57 C 52 106 107 120 83 164 Q 67 185 82 205 M 184 66 Q 222 86 209 139 Q 203 168 224 186", 3),
                line(5, "M 102 101 Q 112 94 122 101 M 152 98 Q 164 89 177 96 M 133 105 L 128 120 L 136 121 M 122 136 Q 138 144 155 132", 3.5),
                dot(5, 113, 101, 4, 5), dot(5, 162, 98, 4, 5),
                spot(0xED8465, 107, 118, 9, 5), spot(0xED8465, 173, 114, 10, 6),
                patch(6, skin, "M 235 262 Q 161 250 116 275 Q 104 285 118 292 L 171 286 L 251 298 Z", 4),
                patch(6, mist, "M 293 295 L 233 257 Q 219 277 223 302 L 292 302 Z", 4),
                patch(6, skin, "M 78 265 Q 109 231 157 243 Q 190 250 198 272 Q 200 281 187 276 Q 177 289 153 274 L 131 268 L 95 285 Z", 4),
                line(6, "M 187 276 L 161 258 M 174 280 L 151 265", 3),
                patch(6, mist, "M 30 302 Q 44 257 98 248 Q 116 258 120 282 L 93 302 Z", 4)
            ], showConstruction: true, artist: "Leonardo da Vinci")
    }

    private static var footbridge: Design {
        let (leaf, moss, jade, pool, pink, light) = (0xBCE762, 0x59B463, 0x187769, 0x67CFDB, 0xFF84AE, 0xFFF3BC)
        let lily = curve("M 0 0 Q -28 0 -31 -28 L -12 -21 Q -10 -35 0 -41 Q 10 -35 12 -21 L 31 -28 Q 28 0 0 0 Z")
        return Design(id: "masters-japanese-footbridge", title: "Japanese Footbridge", topic: .museum,
            paper: 0xB1F0EA, palette: [leaf, moss, jade, pool, pink, light], steps: [
                "Frame the pond with drooping willow leaves.",
                "Curve two long arches across the water.",
                "Join the arches with short upright posts.",
                "Float round lily pads with a slice missing.",
                "Open a fan of petals on each big pad."
            ], parts: [
                patch(1, pool, "M 11 137 Q 158 106 309 137 L 309 304 L 11 304 Z", 4),
                patch(1, moss, "M 11 17 L 144 17 Q 163 63 131 97 L 124 59 Q 120 123 73 154 Q 47 175 11 170 Z", 4),
                patch(1, leaf, "M 11 17 L 99 17 Q 105 77 74 102 L 69 53 Q 64 132 35 141 L 32 74 L 11 115 Z", 4),
                patch(1, jade, "M 309 23 Q 260 8 220 25 Q 176 59 180 126 L 214 77 Q 206 137 254 163 L 309 178 Z", 4),
                patch(1, leaf, "M 309 17 L 254 17 Q 218 43 233 100 L 261 54 Q 247 113 269 134 L 285 85 Q 286 131 309 149 Z", 4),
                patch(2, jade, "M 11 138 Q 153 56 309 138 L 309 162 Q 153 82 11 162 Z", 5),
                patch(2, light, "M 11 92 Q 153 10 309 92 L 309 105 Q 153 23 11 105 Z", 4),
                line(3, "M 25 99 L 25 130 M 68 80 L 68 111 M 112 68 L 112 100 M 158 65 L 158 97 M 204 69 L 204 102 M 250 81 L 250 113 M 294 98 L 294 131", 6),
                shine(light, "M 24 147 Q 152 76 296 147 M 36 183 L 90 183 M 124 154 L 200 154 M 236 197 L 283 197 M 114 240 L 163 240 M 191 285 L 260 285", 4),
                patch(4, leaf, "M 83 199 C 13 180 -4 234 71 236 C 130 236 145 204 111 200 L 73 218 Z", 4),
                patch(4, moss, "M 211 182 C 263 152 285 194 234 200 Q 196 203 191 185 L 216 190 Z", 4),
                patch(4, jade, "M 274 233 C 314 255 264 280 208 264 C 155 249 203 220 247 230 L 231 246 Z", 4),
                patch(4, moss, "M 126 261 C 55 241 39 291 114 291 C 159 291 179 270 151 263 L 119 278 Z", 4),
                flower(5, pink, lily, 65, 214), flower(5, light, lily, 231, 245), flower(5, pink, lily, 108, 274)
            ], showConstruction: true, artist: "Claude Monet")
    }

    private static func flower(_ step: Int, _ color: Int, _ petals: Path, _ x: CGFloat, _ y: CGFloat) -> Part {
        Part(step: step, path: petals.offsetBy(dx: x, dy: y), kind: .patch, color: color, weight: 4)
    }

    private static var pearl: Design {
        let (cobalt, sky, gold, skin, ivory, rust) = (0x2367CC, 0x65D9F3, 0xFFC652, 0xFFBD8C, 0xFFF7D7, 0xC36A42)
        return Design(id: "masters-pearl-earring", title: "Girl & a Pearl Earring", topic: .museum,
            paper: 0x194350, palette: [cobalt, sky, gold, skin, ivory, rust], steps: [
                "Start with a sloping coat and a white collar.",
                "Drape a long scarf down the right side.",
                "Curve a cheek, chin and ear in profile.",
                "Wrap two bands of cloth around the head.",
                "Add glancing eyes and parted lips.",
                "Hang a shiny pear-shaped earring."
            ], parts: [
                patch(1, rust, "M 52 302 Q 74 244 144 219 L 209 194 Q 261 243 274 302 Z", 5),
                line(1, "M 100 302 Q 104 271 142 257 M 143 302 Q 141 283 157 278", 4),
                patch(1, ivory, "M 108 237 L 125 211 L 196 179 Q 229 187 240 220 Q 157 222 128 259 Z", 5),
                patch(2, gold, "M 196 48 Q 260 43 258 107 C 253 207 282 228 291 265 L 252 280 Q 211 222 222 147 Z", 5),
                patch(2, sky, "M 240 253 L 283 239 L 296 270 L 252 283 Z", 4),
                line(2, "M 240 146 Q 237 194 258 228", 4),
                patch(3, skin, "M 80 103 Q 71 126 75 140 L 60 162 Q 58 168 73 170 C 75 194 88 220 117 214 L 134 211 L 134 227 Q 158 210 198 206 L 194 161 Q 229 126 210 99 Q 177 43 116 62 Z", 5),
                patch(3, rust, "M 187 117 Q 217 99 206 135 Q 199 158 178 152 Z", 4),
                patch(4, gold, "M 69 106 Q 53 26 132 14 Q 217 4 247 80 Q 225 56 178 101 Z", 5),
                patch(4, cobalt, "M 66 110 Q 96 24 199 46 Q 243 55 245 105 Q 199 93 181 135 Q 150 83 66 110 Z", 5),
                patch(4, sky, "M 66 110 Q 119 43 208 71 Q 158 72 181 135 Q 135 90 66 110 Z", 4),
                line(5, "M 79 126 Q 88 118 98 123 M 116 121 Q 132 112 147 124 M 89 168 L 95 165", 3.5),
                patch(5, ivory, "M 110 140 Q 124 119 147 137 Q 130 148 110 140 Z", 3),
                dot(5, 122, 136, 6, 7), dot(5, 87, 139, 5, 6),
                patch(5, rust, "M 78 183 Q 86 174 93 179 Q 102 175 114 182 Q 95 202 78 183 Z", 3),
                line(5, "M 81 184 L 103 183", 2.5),
                spot(ivory, 120, 134, 2, 2), spot(ivory, 85, 137, 2, 2),
                line(6, "M 187 145 L 185 163", 4),
                patch(6, ivory, "M 185 155 C 181 155 164 177 166 189 C 170 211 203 208 203 186 Q 202 172 185 155 Z", 4),
                shine(sky, "M 175 187 Q 180 199 193 192", 5), spot(snow, 181, 176, 5, 7)
            ], showConstruction: true, artist: "Johannes Vermeer")
    }

    private static var sunflowers: Design {
        let (lemon, gold, orange, seed, green, cream) = (0xFFEB56, 0xFFBC24, 0xFF8139, 0x99492A, 0x579D53, 0xFFF3CF)
        let petals = curve("M -42 -20 Q -31 -26 -23 -25 Q -25 -36 -13 -46 L 1 -33 Q 8 -45 21 -45 L 24 -28 Q 40 -32 45 -22 L 35 -6 Q 48 0 46 12 L 30 18 Q 37 28 29 39 L 12 33 Q 10 47 -5 47 L -14 33 Q -22 43 -35 36 L -31 17 Q -43 21 -47 6 L -33 -5 Z")
        return Design(id: "masters-sunflowers", title: "Sunflowers", topic: .museum,
            paper: 0xBDE9E3, palette: [lemon, gold, orange, seed, green, cream], steps: [
                "Set a round vase on a low table.",
                "Split the vase into two bands of colour.",
                "Fan out stems and curl the leaves.",
                "Draw spiky petals around five flowers.",
                "Fill the middles with big seed circles."
            ], parts: [
                patch(1, lemon, "M 11 251 L 309 251 L 309 305 L 11 305 Z", 4),
                patch(1, cream, "M 113 184 Q 127 199 98 226 C 78 250 104 294 138 294 L 184 294 C 226 292 237 246 217 220 Q 193 197 206 184 Z", 5),
                patch(2, gold, "M 113 184 Q 127 199 98 226 Q 88 237 92 252 Q 158 265 226 249 Q 228 233 217 220 Q 193 197 206 184 Z", 4),
                oval(2, orange, 160, 185, 48, 9, 4),
                line(3, "M 141 183 Q 110 131 55 113 M 151 184 Q 150 102 111 53 M 162 185 L 170 111 M 176 183 Q 187 92 215 54 M 186 184 Q 209 148 262 133", 5),
                patch(3, green, "M 128 165 Q 74 138 41 211 Q 72 186 98 188 Q 120 187 128 165 Z", 4),
                patch(3, green, "M 205 158 C 250 135 292 176 266 218 Q 260 182 225 180 Z", 4),
                patch(3, green, "M 137 95 Q 119 86 98 128 Q 94 99 104 84 Z", 4),
                flower(4, lemon, petals, 57, 110), flower(4, gold, petals, 112, 58), flower(4, orange, petals, 211, 59),
                flower(4, gold, petals, 260, 121), flower(4, lemon, petals, 162, 119),
                oval(5, seed, 57, 110, 22, 24, 4), oval(5, orange, 112, 58, 23, 21, 4),
                oval(5, seed, 211, 59, 24, 25, 4), oval(5, lemon, 260, 121, 21, 24, 4),
                oval(5, orange, 162, 119, 26, 26, 4),
                shine(gold, "M 45 110 Q 48 94 63 98 M 201 70 Q 189 52 211 47", 4),
                shine(seed, "M 154 131 Q 145 120 156 112 Q 167 104 174 119", 4),
                shine(cream, "M 108 238 L 120 222", 5)
            ], showConstruction: true, artist: "Vincent van Gogh")
    }

    private static var composition: Design {
        let (purple, red, blue, teal, amber, white) = (0x654AA3, 0xF04D56, 0x4385F5, 0x49CABC, 0xFFC536, 0xFFF8EE)
        return Design(id: "masters-composition-viii", title: "Composition VIII", topic: .museum,
            paper: 0xFFEAC3, palette: [purple, red, blue, teal, amber, white], steps: [
                "Nest three big circles near the top left.",
                "Balance them with a tall, skinny triangle.",
                "Cross the page with slanting lines and arcs.",
                "Tilt a little checkerboard beside the triangle.",
                "Scatter small circles in the empty spaces."
            ], parts: [
                oval(1, red, 79, 82, 64, 64, 4), oval(1, purple, 79, 82, 55, 55, 9),
                oval(1, blue, 79, 82, 31, 31, 4),
                patch(2, white, "M 101 276 L 195 24 L 165 287 Z", 5),
                patch(2, amber, "M 146 154 L 184 120 L 177 190 Z", 3),
                patch(2, teal, "M 19 246 L 92 186 L 135 221 Z", 4),
                line(3, "M 13 287 L 291 87 M 81 252 L 304 159 M 70 304 L 274 30 M 218 51 L 287 79", 3),
                line(3, "M 28 198 C 11 152 85 134 99 181 C 80 127 133 119 147 145 M 209 247 C 221 195 292 196 303 236", 6),
                patch(3, amber, "M 216 284 C 214 242 279 230 292 270 Z", 4),
                patch(4, white, "M 238 99 L 302 133 L 268 197 L 204 163 Z", 4),
                patch(4, red, "M 238 99 L 270 116 L 253 148 L 221 131 Z", 3),
                patch(4, purple, "M 253 148 L 285 165 L 268 197 L 236 180 Z", 3),
                line(4, "M 226 115 L 298 154 M 207 145 L 277 183 M 257 104 L 219 176 M 289 121 L 251 193", 2.5),
                oval(5, amber, 277, 49, 18, 18, 4), oval(5, red, 210, 82, 11, 11, 3),
                oval(5, teal, 56, 174, 13, 13, 3), oval(5, blue, 46, 279, 16, 16, 4),
                oval(5, red, 193, 259, 14, 14, 4), dot(5, 156, 43, 6), dot(5, 239, 35, 5)
            ], showConstruction: true, artist: "Wassily Kandinsky")
    }

    private static var catAndBird: Design {
        let (honey, peach, jade, lime, berry, red) = (0xFFB63D, 0xFFCE8D, 0x47BC9E, 0xCDEA60, 0xBE4157, 0xFE6652)
        return Design(id: "masters-cat-and-bird", title: "Cat and Bird", topic: .museum,
            paper: 0xFF925B, palette: [honey, peach, jade, lime, berry, red], steps: [
                "Give a wide cat face two pointed ears.",
                "Fit a triangle inside each ear.",
                "Draw leaf-shaped eyes and tall pupils.",
                "Connect a heart nose to two round cheeks.",
                "Perch a little bird between the ears."
            ], parts: [
                patch(1, honey, "M 22 17 L 99 71 Q 159 56 220 71 L 298 17 L 301 197 C 299 270 223 298 160 301 C 82 297 17 264 19 197 Z", 5),
                patch(2, red, "M 39 52 L 91 89 L 41 118 Z", 4),
                patch(2, red, "M 281 52 L 228 89 L 279 118 Z", 4),
                patch(3, jade, "M 24 154 Q 91 86 141 164 Q 78 212 24 154 Z", 5),
                patch(3, jade, "M 179 164 Q 230 87 296 154 Q 239 212 179 164 Z", 5),
                oval(3, lime, 85, 152, 24, 32, 4), oval(3, lime, 235, 152, 24, 32, 4),
                dot(3, 89, 152, 8, 23), dot(3, 231, 152, 8, 23),
                spot(snow, 94, 144, 5, 6), spot(snow, 236, 144, 5, 6),
                patch(4, peach, "M 27 206 Q 96 171 160 224 Q 225 171 293 206 C 280 269 203 295 160 253 C 124 295 40 270 27 206 Z", 4),
                line(4, "M 141 164 L 146 209 M 179 164 L 174 209 M 160 227 L 160 253 M 12 215 L 102 225 M 16 255 L 104 238 M 308 215 L 218 225 M 304 255 L 216 238", 4),
                patch(4, berry, "M 160 203 C 139 181 106 211 160 238 C 214 211 181 180 160 203 Z", 4),
                patch(5, red, "M 107 78 L 144 90 Q 161 69 174 80 Q 183 55 200 68 L 217 78 L 202 84 Q 187 128 145 108 L 112 119 L 126 98 Z", 4),
                patch(5, berry, "M 176 88 Q 158 118 140 86 L 129 59 Q 161 64 176 88 Z", 3.5),
                dot(5, 191, 76, 3.5), line(5, "M 154 112 L 149 125 M 174 112 L 176 125", 3)
            ], showConstruction: true, artist: "Paul Klee")
    }

    private static var scream: Design {
        let (orange, gold, blue, water, plank, face) = (0xF45B3D, 0xFFD05B, 0x394680, 0x64C4CF, 0xCA7451, 0xFFE2A3)
        return Design(id: "masters-scream", title: "The Scream", topic: .museum,
            paper: 0xFF9764, palette: [orange, gold, blue, water, plank, face], steps: [
                "Sweep wavy stripes across the sky.",
                "Bend the shore around a twisting fjord.",
                "Stretch a bridge from the far left corner.",
                "Draw a wobbly coat and a pear-shaped head.",
                "Cup both cheeks with long hands.",
                "Open two round eyes and an O-shaped mouth."
            ], parts: [
                patch(1, orange, "M 12 22 C 82 61 203 10 308 17 L 308 40 C 209 66 137 39 77 67 Q 47 76 12 50 Z", 4),
                patch(1, gold, "M 12 74 C 103 114 106 33 226 74 Q 265 90 308 52 L 308 95 Q 262 117 209 96 C 136 70 69 145 12 92 Z", 4),
                patch(2, blue, "M 12 119 C 77 132 81 75 180 100 Q 250 130 308 86 L 308 304 L 12 304 Z", 5),
                patch(2, water, "M 59 141 C 161 139 147 101 240 129 Q 278 144 308 108 L 308 155 C 263 194 228 175 232 209 Q 242 248 308 208 L 308 249 C 201 305 165 202 228 164 Z", 4),
                patch(3, plank, "M 12 127 L 308 279 L 308 304 L 12 304 Z", 5),
                patch(3, gold, "M 12 132 L 298 304 L 255 304 L 12 145 Z", 4),
                line(3, "M 12 156 L 209 304 M 12 181 L 127 304 M 66 164 L 66 194 M 109 192 L 109 225", 4),
                dot(3, 28, 114, 6, 8), dot(3, 48, 120, 6, 8), line(3, "M 28 126 L 26 156 M 48 131 L 45 170", 9),
                patch(4, blue, "M 115 304 C 86 275 119 225 143 215 L 192 208 Q 224 220 206 265 Q 184 286 208 304 Z", 5),
                patch(4, face, "M 130 178 C 100 115 196 96 213 149 C 222 177 193 192 188 214 Q 178 252 153 222 Z", 5),
                patch(5, face, "M 116 275 C 136 218 99 181 117 170 C 130 161 127 196 151 214 Q 162 248 138 284 Z", 4),
                patch(5, face, "M 165 276 C 173 233 193 191 210 179 Q 230 167 216 203 L 186 286 Z", 4),
                oval(6, gold, 149, 163, 10, 12, 3.5), oval(6, gold, 183, 160, 10, 12, 3.5),
                dot(6, 149, 162, 4), dot(6, 182, 159, 4), dot(6, 168, 201, 10, 16),
                line(6, "M 162 174 L 161 180 L 168 180", 3)
            ], showConstruction: true, artist: "Edvard Munch")
    }

    private static var blueHorse: Design {
        let (blue, navy, sky, red, gold, green) = (0x3474EB, 0x2F438D, 0x82DCFF, 0xFF5C58, 0xFFD348, 0x52B978)
        return Design(id: "masters-blue-horse", title: "Blue Horse I", topic: .museum,
            paper: 0xFFC992, palette: [blue, navy, sky, red, gold, green], steps: [
                "Layer red peaks and rolling fields.",
                "Sweep a long tail down the right side.",
                "Stand the horse on four tapered legs.",
                "Curve the back into a high, proud neck.",
                "Add a flowing mane and pointed ears.",
                "Bend the head down and draw a sleepy eye."
            ], parts: [
                patch(1, red, "M 11 62 Q 75 82 96 53 L 158 18 L 217 64 Q 269 36 309 25 L 309 290 L 11 290 Z", 4),
                patch(1, gold, "M 11 109 Q 74 52 172 110 Q 232 138 309 76 L 309 298 L 11 298 Z", 4),
                patch(1, green, "M 11 228 C 62 136 163 252 309 156 L 309 304 L 11 304 Z", 4),
                patch(2, navy, "M 226 121 C 310 109 268 230 297 257 Q 252 245 253 183 Q 246 162 226 152 Z", 5),
                patch(3, navy, "M 111 164 L 146 180 L 145 236 L 156 291 L 131 291 Q 109 241 111 164 Z", 4),
                patch(3, navy, "M 181 174 L 225 168 Q 207 231 222 273 L 201 285 Q 168 232 181 174 Z", 4),
                patch(3, blue, "M 99 155 L 135 183 L 116 242 L 105 297 L 81 297 Q 97 253 87 209 Z", 4),
                patch(3, blue, "M 214 163 L 254 166 Q 238 217 254 238 L 242 291 L 219 291 L 230 244 Q 199 205 214 163 Z", 4),
                line(3, "M 87 280 L 108 280 M 127 275 L 153 275 M 197 272 L 216 262 M 225 275 L 245 275", 4),
                patch(4, blue, "M 86 205 C 76 139 60 70 122 60 C 163 49 159 131 215 117 C 266 102 278 167 237 203 Q 206 223 171 201 Q 148 193 129 211 Q 100 228 86 205 Z", 5),
                patch(4, sky, "M 115 205 Q 118 155 139 116 Q 150 178 203 194 Q 155 185 115 205 Z", 4),
                patch(5, navy, "M 78 87 Q 83 46 126 41 C 181 32 149 101 210 116 Q 175 142 154 100 Q 131 57 78 87 Z", 4),
                patch(5, sky, "M 79 92 Q 55 76 58 51 Q 81 58 88 78 Q 91 57 115 47 Q 119 83 99 95 Z", 4),
                patch(6, blue, "M 86 77 Q 58 74 53 114 L 27 161 Q 25 182 54 184 L 88 154 Q 119 157 125 114 Q 127 78 86 77 Z", 5),
                patch(6, sky, "M 31 155 Q 50 150 64 175 Q 50 196 31 177 Q 22 169 31 155 Z", 4),
                line(6, "M 72 112 Q 84 127 97 110 M 44 175 L 51 176", 4), dot(6, 40, 165, 4),
                shine(sky, "M 209 135 Q 237 122 246 148 M 60 128 L 74 96", 6)
            ], showConstruction: true, artist: "Franz Marc")
    }

    // Tableau I (1921): unequal blocks share the same heavy grid lines.
    private static var tableau: Design {
        let (red, yellow, blue, ink, ivory, grey) = (0xEC3933, 0xFFDA28, 0x1664BD, 0x292936, 0xFFF9E9, 0xCBD3DD)
        return Design(id: "masters-tableau-i", title: "Tableau I", topic: .museum,
            paper: 0xBCE7E3, palette: [red, yellow, blue, ink, ivory, grey], steps: [
                "Stack a short box on a tall box at the left.",
                "Add a thin strip above a big red square.",
                "Split the right column into three blocks.",
                "Run a row of uneven tiles along the bottom."
            ], parts: [
                patch(1, grey, "M 15 15 L 73 15 L 73 91 L 15 91 Z", 8),
                patch(1, ivory, "M 15 91 L 73 91 L 73 243 L 15 243 Z", 8),
                patch(2, ivory, "M 73 15 L 267 15 L 267 49 L 73 49 Z", 8),
                patch(2, red, "M 73 49 L 267 49 L 267 243 L 73 243 Z", 8),
                patch(3, yellow, "M 267 15 L 305 15 L 305 49 L 267 49 Z", 8),
                patch(3, grey, "M 267 49 L 305 49 L 305 174 L 267 174 Z", 8),
                patch(3, ivory, "M 267 174 L 305 174 L 305 243 L 267 243 Z", 8),
                patch(4, yellow, "M 15 243 L 73 243 L 73 305 L 15 305 Z", 8),
                patch(4, ink, "M 73 243 L 119 243 L 119 305 L 73 305 Z", 8),
                patch(4, ivory, "M 119 243 L 220 243 L 220 305 L 119 305 Z", 8),
                patch(4, blue, "M 220 243 L 267 243 L 267 305 L 220 305 Z", 8),
                patch(4, grey, "M 267 243 L 305 243 L 305 305 L 267 305 Z", 8)
            ], showConstruction: true, artist: "Piet Mondrian")
    }

    private static var sleepingGypsy: Design {
        let (sand, fur, mane, blue, red, cream) = (0xF5C579, 0xE69343, 0x995238, 0x4185C9, 0xEE665B, 0xFFEDB6)
        return Design(id: "masters-sleeping-gypsy", title: "The Sleeping Gypsy", topic: .museum,
            paper: 0x244D81, palette: [sand, fur, mane, blue, red, cream], steps: [
                "Set a full moon over the desert hills.",
                "Draw the lion's body and curling tail.",
                "Ring a gentle face with a shaggy mane.",
                "Lay a sleeping traveller across the sand.",
                "Wrap the blanket in curved stripes.",
                "Rest a round mandolin in front."
            ], parts: [
                oval(1, cream, 261, 48, 30, 30, 4),
                patch(1, blue, "M 11 121 Q 34 130 74 97 L 134 125 Q 156 93 214 107 Q 263 116 309 85 L 309 278 L 11 278 Z", 4),
                patch(1, sand, "M 11 168 Q 75 151 161 164 Q 237 184 309 153 L 309 303 L 11 303 Z", 4),
                line(2, "M 231 111 C 242 41 195 52 188 23", 7),
                patch(2, mane, "M 189 42 Q 165 44 165 16 Q 194 12 189 42 Z", 4),
                patch(2, fur, "M 100 108 Q 126 123 172 104 C 248 65 280 109 254 149 L 271 194 L 241 194 L 214 154 Q 186 169 157 156 L 159 204 L 135 204 L 117 156 Z", 5),
                line(2, "M 215 154 Q 205 136 215 123 M 139 156 L 144 190", 4),
                patch(3, mane, "M 57 88 Q 50 58 91 62 Q 126 35 161 83 L 151 84 Q 180 106 164 141 L 154 127 Q 152 160 123 173 L 118 154 L 96 167 L 62 137 L 44 140 Z", 5),
                patch(3, fur, "M 64 90 Q 85 77 107 97 Q 118 79 129 94 Q 140 109 119 115 Q 113 140 92 141 L 78 162 Q 58 169 48 147 L 59 122 Q 48 105 64 90 Z", 4),
                dot(3, 81, 118, 5), dot(3, 55, 144, 7, 5), line(3, "M 69 151 Q 79 154 85 145 M 71 106 L 87 108", 3),
                patch(4, blue, "M 18 215 Q 24 164 70 174 L 120 207 L 101 234 L 22 234 Z", 4),
                patch(4, mane, "M 51 201 Q 62 172 83 178 L 93 169 L 106 180 Q 135 180 138 209 L 102 228 Q 65 237 51 201 Z", 4),
                line(4, "M 72 191 Q 77 200 86 193 M 102 190 L 109 192", 3),
                patch(4, red, "M 101 228 Q 124 165 185 177 Q 237 198 291 197 L 302 244 Q 199 253 101 228 Z", 5),
                patch(5, cream, "M 132 235 Q 132 191 163 176 L 190 179 Q 157 204 164 240 Z", 4),
                patch(5, blue, "M 193 243 Q 186 209 213 188 L 244 194 Q 219 218 224 246 Z", 4),
                patch(5, cream, "M 254 246 Q 246 221 264 196 L 279 197 Q 266 224 278 245 Z", 4),
                patch(6, mane, "M 80 273 L 204 259 L 224 264 L 220 275 L 81 290 Z", 4),
                oval(6, fur, 71, 272, 42, 27, 4), oval(6, mane, 82, 272, 12, 12, 3),
                shine(cream, "M 49 274 L 206 266 M 49 278 L 205 270", 2)
            ], showConstruction: true, artist: "Henri Rousseau")
    }

    private static var sunrise: Design {
        let (sun, haze, mist, blue, hull, gold) = (0xFF6131, 0xFFD3AD, 0x9CC8DA, 0x5D93BA, 0x374D7B, 0xFFAC51)
        return Design(id: "masters-impression-sunrise", title: "Impression, Sunrise", topic: .museum,
            paper: 0xAFDFEC, palette: [sun, haze, mist, blue, hull, gold], steps: [
                "Pull long, thin clouds over the harbour.",
                "Hang a round sun in the open sky.",
                "Build a misty port with tall masts.",
                "Zigzag the reflection across the water.",
                "Float two boats with tiny passengers."
            ], parts: [
                patch(1, haze, "M 11 38 C 103 55 165 5 309 22 L 309 46 C 240 28 93 84 11 60 Z", 4),
                patch(1, mist, "M 12 88 Q 67 72 165 82 Q 96 88 64 107 L 12 108 Z", 4),
                oval(2, sun, 220, 91, 28, 28, 4),
                patch(3, blue, "M 11 149 Q 42 129 78 139 L 80 82 L 94 82 L 98 133 L 115 126 L 116 108 L 131 108 L 132 130 Q 158 137 182 158 L 11 162 Z", 4),
                patch(3, mist, "M 165 160 Q 209 128 245 140 L 258 115 L 294 115 L 309 101 L 309 167 Z", 4),
                line(3, "M 45 150 L 45 79 L 12 126 M 61 151 L 61 66 M 153 144 L 154 103 M 267 139 L 267 69 L 300 92 M 289 140 L 289 60", 3.5),
                patch(4, blue, "M 11 157 L 309 157 L 309 303 L 11 303 Z", 4),
                patch(4, gold, "M 198 167 L 239 168 L 225 178 L 251 184 L 236 195 L 190 193 L 212 184 L 183 180 Z", 3.5),
                patch(4, sun, "M 205 208 L 246 205 L 231 217 L 258 223 L 194 229 L 181 219 Z", 3.5),
                patch(4, gold, "M 184 244 L 243 239 L 264 250 L 222 252 L 253 265 L 163 263 L 181 252 L 159 249 Z", 3.5),
                shine(mist, "M 29 174 L 79 173 M 109 213 L 165 209 M 254 172 L 296 170 M 265 204 L 294 199 M 25 212 L 61 213 M 226 284 L 281 280 M 149 275 L 198 275", 5),
                patch(5, hull, "M 115 174 Q 151 184 183 170 Q 165 209 115 174 Z", 4),
                line(5, "M 150 175 L 152 164 M 162 181 L 176 195", 5), dot(5, 152, 159, 6),
                patch(5, hull, "M 26 230 Q 81 252 160 230 C 154 269 48 275 26 230 Z", 5),
                line(5, "M 73 242 L 76 218 M 106 239 L 102 211", 13),
                dot(5, 77, 208, 8), dot(5, 102, 200, 8),
                line(5, "M 101 219 L 126 224 L 154 276 M 68 273 L 115 275 M 47 282 L 81 285", 4)
            ], showConstruction: true, artist: "Claude Monet")
    }

    private static var adele: Design {
        let (gold, cream, black, aqua, red, peach) = (0xFFBD2B, 0xFFECAE, 0x48354C, 0x4DC2BA, 0xD85041, 0xFFC9A3)
        return Design(id: "masters-adele-bloch-bauer", title: "Adele Bloch-Bauer I", topic: .museum,
            paper: 0xFFDC74, palette: [gold, cream, black, aqua, red, peach], steps: [
                "Curl spirals inside a golden chair.",
                "Spread a wide dress into a triangle.",
                "Pile dark curls above an oval face.",
                "Add a necklace, eyes and rosebud lips.",
                "Fold two hands across the dress.",
                "Decorate the skirt with eyes and diamonds."
            ], parts: [
                patch(1, gold, "M 19 298 L 38 59 Q 120 30 277 73 L 303 298 Z", 4),
                line(1, "M 60 136 C 23 98 99 59 95 106 C 94 130 56 119 74 105 M 242 86 C 285 77 284 144 248 128 C 229 119 254 98 260 111 M 34 182 C 63 160 82 195 56 211 Q 36 208 48 195 M 275 219 C 303 176 243 159 248 196 Q 255 214 269 199", 4),
                patch(2, cream, "M 14 304 L 104 143 Q 168 115 218 143 L 306 304 Z", 5),
                patch(2, gold, "M 73 304 L 122 149 L 195 141 L 244 304 Z", 4),
                patch(3, black, "M 105 85 Q 69 60 106 40 Q 108 15 137 22 Q 166 4 185 21 Q 215 11 222 40 Q 247 61 219 84 Q 215 111 188 100 L 123 106 Q 97 101 105 85 Z", 5),
                patch(3, peach, "M 117 67 Q 138 71 166 38 Q 167 57 202 62 Q 202 105 179 116 L 184 142 L 158 163 L 133 145 L 140 119 Q 115 109 117 67 Z", 4),
                patch(4, aqua, "M 136 120 Q 153 126 181 116 L 184 139 Q 162 150 133 140 Z", 4),
                line(4, "M 148 124 L 146 140 M 165 123 L 166 141 M 129 80 Q 137 73 146 80 M 165 77 Q 175 70 185 77 M 154 83 L 151 92 L 156 92", 3),
                dot(4, 137, 81, 4), dot(4, 174, 78, 4),
                patch(4, red, "M 145 104 Q 149 98 154 101 Q 163 97 167 101 Q 159 114 145 104 Z", 2.5),
                patch(5, peach, "M 105 185 L 129 163 Q 151 161 164 152 L 195 160 Q 212 166 207 176 Q 213 193 197 196 L 178 183 L 155 182 L 131 203 Z", 4),
                patch(5, peach, "M 215 191 L 192 172 L 160 163 Q 149 160 149 170 L 129 180 Q 122 195 136 200 L 162 189 Q 170 198 181 193 L 200 209 Z", 4),
                line(5, "M 149 170 L 167 175 M 135 188 L 152 179", 3),
                patch(6, red, "M 94 209 L 77 274 L 52 290 L 55 263 Z", 4),
                patch(6, aqua, "M 226 210 L 265 263 L 267 290 L 244 275 Z", 4),
                patch(6, cream, "M 121 225 Q 156 182 194 225 Q 155 262 121 225 Z", 4),
                oval(6, aqua, 157, 224, 15, 15, 3), dot(6, 157, 224, 7),
                patch(6, cream, "M 96 272 Q 122 234 151 272 Q 124 305 96 272 Z", 4),
                patch(6, cream, "M 165 272 Q 195 235 220 272 Q 193 303 165 272 Z", 4),
                dot(6, 123, 271, 11), dot(6, 193, 271, 11),
                shine(cream, "M 56 32 L 77 29 M 244 43 L 260 49 M 27 237 L 34 222 M 286 244 L 290 258", 6)
            ], showConstruction: true, artist: "Gustav Klimt")
    }

    private static var boatingParty: Design {
        let (blue, sail, shirt, yellow, peach, rose) = (0x4398D1, 0xFFF4CD, 0x354A7C, 0xFFC446, 0xF9B985, 0xEF7771)
        return Design(id: "masters-boating-party", title: "The Boating Party", topic: .museum,
            paper: 0x9DE1ED, palette: [blue, sail, shirt, yellow, peach, rose], steps: [
                "Billow a tall sail above the blue sea.",
                "Curve the side of the boat like a smile.",
                "Seat a mother in a sun hat on the left.",
                "Nestle a baby in her arms.",
                "Draw the rower from behind in a big hat.",
                "Reach a long oar across the boat."
            ], parts: [
                patch(1, blue, "M 11 54 L 309 54 L 309 285 L 11 285 Z", 4),
                patch(1, sail, "M 11 17 L 143 17 Q 78 68 11 160 Z", 4),
                shine(sail, "M 166 70 L 195 70 M 267 88 L 301 88 M 29 154 L 54 154 M 133 123 L 162 123 M 181 97 L 216 97", 4),
                patch(2, yellow, "M 11 181 Q 191 251 309 130 L 309 304 L 11 304 Z", 5),
                patch(2, rose, "M 11 221 Q 211 300 309 163 L 309 304 L 11 304 Z", 4),
                patch(3, blue, "M 14 264 Q 13 153 68 130 Q 113 115 131 167 L 171 242 L 114 289 Z", 5),
                patch(3, peach, "M 67 92 Q 99 71 118 103 L 127 119 L 121 122 Q 117 148 95 138 L 84 150 L 62 133 Z", 4),
                oval(3, shirt, 63, 107, 21, 25, 4),
                patch(3, yellow, "M 26 107 Q 24 99 60 82 C 55 56 97 39 111 73 Q 145 64 148 78 Q 120 83 92 101 Q 46 122 26 107 Z", 4),
                dot(3, 108, 110, 4), line(3, "M 107 126 L 116 127 M 60 82 L 111 73", 3.5),
                patch(4, sail, "M 119 176 Q 141 159 158 190 L 182 214 L 157 248 Q 109 235 94 193 Z", 4),
                oval(4, peach, 136, 163, 22, 23, 4), dot(4, 128, 162, 3), dot(4, 145, 162, 3),
                line(4, "M 130 173 Q 136 179 142 173", 3),
                patch(4, peach, "M 59 176 Q 68 204 125 202 Q 153 211 135 221 Q 68 241 39 196 Z", 4),
                patch(5, shirt, "M 79 304 Q 88 261 181 243 Q 156 192 198 156 L 263 116 L 308 142 L 308 304 Z", 5),
                patch(5, peach, "M 199 118 Q 213 84 256 94 L 275 144 L 225 173 L 211 146 Q 195 149 199 118 Z", 4),
                patch(5, yellow, "M 159 132 Q 153 115 195 91 Q 198 56 246 66 L 270 87 Q 310 83 308 98 Q 244 140 159 132 Z", 5),
                line(5, "M 195 91 Q 237 103 270 87 M 208 160 L 222 191 L 285 142 M 179 245 Q 193 261 221 250", 4),
                patch(6, yellow, "M 14 248 L 223 210 L 228 225 L 15 272 Z", 4),
                patch(6, peach, "M 181 212 Q 191 192 211 201 L 234 214 L 210 235 L 193 228 Q 175 235 177 223 Z", 4),
                patch(6, shirt, "M 265 165 Q 291 175 286 210 L 248 246 L 205 232 L 213 197 L 239 202 Z", 4)
            ], showConstruction: true, artist: "Mary Cassatt")
    }

    private static var apples: Design {
        let (wood, red, green, gold, cloth, teal) = (0xC5804F, 0xF25340, 0xA6CE4B, 0xFFBB38, 0xFFF2D7, 0x287378)
        return Design(id: "masters-basket-of-apples", title: "The Basket of Apples", topic: .museum,
            paper: 0xA7CED6, palette: [wood, red, green, gold, cloth, teal], steps: [
                "Tilt the tabletop and drape a folded cloth.",
                "Stand a tall bottle behind the fruit.",
                "Tip a woven basket onto its side.",
                "Pile up apples with short, bent stems.",
                "Balance a stack of biscuits on a plate."
            ], parts: [
                patch(1, wood, "M 12 135 L 309 152 L 309 282 L 12 303 Z", 5),
                patch(1, cloth, "M 12 212 L 78 142 L 176 151 L 225 181 L 217 217 L 288 255 L 245 298 L 185 275 L 137 305 L 110 267 L 37 285 Z", 4),
                line(1, "M 37 282 L 64 242 L 100 252 M 137 303 L 160 252 L 181 242 M 260 257 L 220 235", 4),
                patch(2, teal, "M 181 26 L 203 27 L 205 86 C 205 101 225 100 225 127 L 222 188 Q 186 203 153 186 L 156 125 Q 156 111 175 92 Z", 5),
                patch(2, gold, "M 178 20 L 206 21 L 207 41 L 176 40 Z", 4),
                shine(cloth, "M 189 54 L 186 87 M 204 112 Q 216 116 214 149", 4),
                patch(3, wood, "M 18 105 L 85 67 L 159 151 L 127 206 L 42 204 Z", 5),
                line(3, "M 27 144 L 57 149 L 68 201 M 38 178 L 102 183 L 96 200", 4),
                patch(3, gold, "M 26 119 C 4 63 68 38 128 94 Q 198 146 139 180 Q 94 207 26 119 Z", 4),
                oval(4, red, 53, 89, 26, 26, 4), oval(4, green, 101, 100, 25, 26, 4),
                oval(4, gold, 69, 132, 26, 24, 4), oval(4, red, 131, 146, 28, 27, 4),
                oval(4, green, 103, 180, 29, 27, 4), oval(4, gold, 166, 207, 27, 26, 4),
                oval(4, red, 114, 232, 28, 26, 4), oval(4, green, 212, 247, 26, 25, 4),
                line(4, "M 53 73 Q 57 61 50 54 M 103 84 L 111 67 M 63 119 L 57 107 M 135 131 L 143 111 M 104 168 L 102 151 M 171 192 L 183 180 M 103 218 L 101 202 M 215 231 L 228 220", 4),
                shine(cloth, "M 38 93 L 40 86 M 87 103 L 89 96 M 122 139 L 118 145 M 90 181 L 87 188 M 129 228 L 125 222 M 199 250 L 202 244", 5),
                oval(5, cloth, 260, 168, 48, 21, 4),
                patch(5, gold, "M 224 145 L 234 130 L 290 133 L 296 160 Q 249 182 224 162 Z", 4),
                patch(5, gold, "M 232 115 L 247 96 L 293 101 L 289 140 L 235 143 Z", 4),
                line(5, "M 228 154 L 292 147 M 233 127 L 288 120 M 236 114 L 291 109", 3)
            ], showConstruction: true, artist: "Paul Cézanne")
    }

    private static var bedroom: Design {
        let (wall, door, wood, blanket, glass, sheet) = (0x8ABEF4, 0x766FCE, 0xFFBA46, 0xF04D43, 0x54C3A6, 0xFFEB98)
        return Design(id: "masters-bedroom", title: "The Bedroom", topic: .museum,
            paper: 0xFF996A, palette: [wall, door, wood, blanket, glass, sheet], steps: [
                "Join three walls to a floor of long boards.",
                "Add a door and a four-pane window.",
                "Hang two small pictures on the right wall.",
                "Fit a wooden bed into the corner.",
                "Tuck pillows above a bright blanket.",
                "Slide a chair up to the little table."
            ], parts: [
                patch(1, wall, "M 12 15 L 85 34 L 84 187 L 12 275 Z", 4),
                patch(1, wall, "M 85 34 L 223 34 L 222 185 L 84 187 Z", 4),
                patch(1, wall, "M 223 34 L 308 15 L 308 264 L 222 185 Z", 4),
                line(1, "M 84 186 L 12 301 M 117 188 L 80 303 M 155 187 L 148 303 M 192 189 L 238 303", 3),
                patch(2, door, "M 13 40 L 61 66 L 59 216 L 13 271 Z", 5),
                line(2, "M 25 77 L 48 84 L 47 142 L 25 146 Z M 27 223 L 27 172 L 44 168", 3), dot(2, 50, 155, 5),
                patch(2, glass, "M 110 48 L 174 49 L 175 120 L 105 120 Z", 5),
                line(2, "M 142 50 L 140 119 M 109 86 L 174 86", 5),
                patch(3, wood, "M 235 59 L 261 48 L 261 95 L 235 101 Z", 4),
                patch(3, sheet, "M 270 43 L 299 34 L 299 83 L 270 92 Z", 4),
                dot(3, 249, 70, 5, 6), dot(3, 284, 56, 6, 6),
                line(3, "M 242 86 Q 249 74 254 85 M 276 75 Q 283 64 293 72", 4),
                patch(4, wood, "M 176 118 L 185 112 L 188 124 L 263 121 L 264 108 L 278 108 L 286 221 L 187 198 Z", 4),
                patch(4, sheet, "M 187 161 L 265 163 L 302 252 L 135 244 Z", 4),
                patch(4, wood, "M 126 234 L 299 239 L 301 298 L 285 298 L 284 283 L 142 281 L 141 297 L 125 297 Z", 5),
                patch(5, blanket, "M 173 182 L 272 182 L 296 238 L 140 234 Z", 4),
                patch(5, sheet, "M 181 177 Q 191 147 188 137 Q 209 143 230 139 L 223 178 Z", 4),
                patch(5, sheet, "M 222 181 L 232 143 Q 254 149 263 138 L 270 182 Z", 4),
                patch(6, wood, "M 73 160 L 147 155 L 141 212 L 128 212 L 128 179 L 89 182 L 87 217 L 73 217 Z", 4),
                patch(6, glass, "M 87 132 L 120 132 Q 133 160 101 160 Q 76 157 87 132 Z", 4),
                patch(6, wood, "M 26 183 L 81 186 L 82 225 L 104 235 L 100 286 L 87 286 L 87 253 L 51 254 L 50 293 L 36 293 Z", 4),
                patch(6, sheet, "M 34 229 L 80 224 L 104 235 L 46 245 Z", 4),
                line(6, "M 29 198 L 80 201 M 31 214 L 80 216 M 47 202 L 50 216 M 66 202 L 68 216", 3)
            ], showConstruction: true, artist: "Vincent van Gogh")
    }
}
