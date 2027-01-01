extension Design {
    static let kicks = Design(
        id: "kicks", title: "Street Kicks", topic: .street, paper: 0xBAAEFF,
        palette: [0xCCFF49, 0x9CC340, 0x9279FF, 0x5544B7, 0x919DB0, 0xFF7048],
        steps: [
            "Sketch a long sole. Curve it up at the toe and flatten the heel.",
            "Sketch lightly from the toe up to the ankle. Curve down at the heel.",
            "Wrap the heel in a panel. Add a smaller curved patch over the toe.",
            "Add a padded ankle band. Tuck a tall tongue behind it.",
            "Draw four laces like ladder rungs. Erase any lines behind them.",
            "Sketch a lightning bolt on the side. Give the sole some grip."
        ],
        parts: [
            patch(1, snow, "M 19 209 Q 36 217 85 214 L 175 213 Q 196 208 224 207 L 300 210 L 300 236 Q 292 249 221 248 L 110 247 Q 61 249 30 239 Q 14 232 19 209 Z", 5),
            shine(0xBEC4DA, "M 21 216 Q 102 227 201 219 L 297 218 L 297 210 L 23 209 Z"),
            patch(1, 0x343448, "M 20 224 Q 43 238 124 235 L 166 232 L 184 235 L 202 230 L 299 228 L 300 239 Q 298 248 286 248 L 214 250 L 191 248 L 170 251 L 98 250 Q 22 249 20 224 Z", 4),
            patch(2, snow, "M 20 209 C 19 178 31 175 80 165 L 112 149 L 177 102 L 237 88 L 281 111 Q 305 174 297 211 L 224 210 L 168 216 Q 73 222 20 209 Z", 5),
            shine(0xD6DAEC, "M 42 204 L 90 181 L 153 164 L 111 210 Z M 141 193 L 272 114 L 288 207 L 229 206 L 149 212 Z"),
            patch(3, 0x957EFF, "M 20 209 Q 18 179 60 171 Q 93 164 112 179 L 101 217 Q 52 218 20 209 Z", 4),
            shine(0x5D48CA, "M 23 200 Q 64 207 102 203 L 99 214 Q 51 215 23 207 Z"),
            shine(snow, "M 32 189 Q 48 174 75 176", 3.5),
            patch(3, 0x9C84FF, "M 218 211 Q 247 185 242 115 L 281 109 Q 303 159 298 211 Z", 4.5),
            patch(3, 0x332D55, "M 223 211 Q 252 171 296 176 L 298 207 Z", 3.5),
            shine(0xD2FF54, "M 255 196 L 289 188 L 290 199 Z"),
            patch(4, 0x25213D, "M 252 102 L 276 68 Q 279 63 286 68 L 293 74 L 277 116 Z", 4),
            patch(4, 0xCEFF4C, "M 150 126 L 131 83 Q 129 75 140 70 L 169 62 Q 177 62 180 72 L 207 112 Z", 4.5),
            shine(snow, "M 144 81 L 167 74", 4),
            patch(4, 0x38354D, "M 170 111 L 166 83 Q 198 65 228 80 Q 261 93 273 88 Q 286 87 285 112 L 273 132 Z", 5),
            shine(0x77718F, "M 184 84 Q 215 77 236 91", 4),
            patch(4, 0xA08AFF, "M 164 98 Q 185 84 216 96 Q 264 114 282 102 L 286 131 Q 257 141 187 125 L 167 135 Z", 4.5),
            shine(0xCFC6FF, "M 187 100 Q 218 101 246 115", 4),
            patch(5, 0xC9FF49, "M 92 159 Q 128 135 157 100 Q 165 90 179 102 L 199 125 L 131 184 Q 123 192 113 184 Z", 4),
            patch(5, snow, "M 144 106 Q 141 100 149 97 L 176 115 Q 181 121 173 125 Z", 3.5),
            patch(5, snow, "M 129 121 Q 124 113 134 112 L 161 130 Q 166 137 157 140 Z", 3.5),
            patch(5, snow, "M 114 137 Q 108 129 117 127 L 145 146 Q 149 151 141 155 Z", 3.5),
            patch(5, snow, "M 96 151 Q 95 143 103 142 L 129 160 Q 135 167 125 169 Z", 3.5),
            oval(5, 0x332D55, 199, 110, 5, 5, 2.5), oval(5, 0x332D55, 215, 115, 5, 5, 2.5),
            patch(6, 0xCDFF44, "M 119 202 L 209 143 L 197 164 L 273 139 L 174 197 L 184 176 Z", 4.5),
            line(6, "M 45 235 L 43 239 M 67 237 L 65 245 M 89 237 L 87 244 M 110 238 L 109 246 M 236 233 L 233 245 M 255 232 L 252 245 M 274 232 L 272 244", 3),
            shine(0x5D48CA, "M 189 195 L 253 158 L 243 171 Z"),
            shine(0xD3D7E9, "M 140 225 L 208 220 L 260 219", 3),
            shine(0x33314D, "M 64 191 L 71 183 M 76 192 L 83 184 M 88 193 L 95 185", 2.6)
        ], showConstruction: true
    )

    static let headphones = Design(
        id: "headphones", title: "Bass Boost", topic: .street, paper: 0xFFAD84,
        palette: [0x7562F5, 0xACA1FF, 0x383156, 0xDBEF55, 0xFF664C, 0x68C4FF],
        steps: [
            "Start with two tall ovals for the padded ear cups.",
            "Give the cushions depth with another curve on the outside.",
            "Connect the cups with a big arch. Follow its curve for the inside edge.",
            "Add sliding arms and a small round hinge at each end.",
            "Draw a smaller oval on each shell and add your own sound waves."
        ],
        parts: [
            patch(3, 0x32294F, "M 36 177 C -4 -21 320 -17 281 176 L 252 172 C 281 34 52 23 66 172 Z", 6),
            patch(3, 0x9785FF, "M 31 153 C 16 -18 297 -16 285 153 L 264 151 C 273 12 41 13 54 152 Z", 5),
            shine(0xEBE8FF, "M 55 95 C 98 11 222 13 261 98", 6),
            shine(0x6955DE, "M 263 83 Q 281 110 282 146 L 269 145 Z"),
            oval(1, 0x302949, 102, 210, 41, 69, 5), oval(1, 0x302949, 214, 210, 41, 69, 5),
            shine(0x524B76, "M 123 161 C 146 202 134 249 112 269 Q 137 225 112 157 Z M 197 157 Q 167 220 205 270 Q 180 210 214 146 Z"),
            patch(2, 0xA598FF, "M 106 144 C 59 154 66 278 108 278 C 28 291 13 140 106 144 Z", 5),
            patch(2, 0xA598FF, "M 210 144 C 260 154 252 274 210 278 C 288 291 306 140 210 144 Z", 5),
            patch(4, 0x7260F1, "M 23 122 L 59 119 L 68 202 L 40 206 Z", 5),
            patch(4, 0x7260F1, "M 257 119 L 293 122 L 279 206 L 249 202 Z", 5),
            shine(0xD4D0FF, "M 32 130 L 39 166 M 265 128 L 260 164", 5),
            oval(4, 0xD4EF59, 45, 141, 9, 9, 4), oval(4, 0xD4EF59, 272, 141, 9, 9, 4),
            oval(5, 0x7B67FF, 63, 225, 34, 49, 5), oval(5, 0x7B67FF, 253, 225, 34, 49, 5),
            shine(0x4A37AD, "M 53 183 Q 22 224 62 270 Q 97 268 93 219 Q 66 250 53 183 Z M 243 183 Q 211 224 249 270 Q 288 266 283 219 Q 256 250 243 183 Z"),
            line(5, "M 49 223 L 49 230 M 58 208 L 58 240 M 67 216 L 67 234 M 76 212 L 76 239 M 240 223 L 240 230 M 249 208 L 249 240 M 258 216 L 258 234 M 267 212 L 267 239", 4.5),
            shine(snow, "M 40 205 L 47 194 M 231 204 L 238 193", 4)
        ], showConstruction: true
    )

    static let deck = Design(
        id: "skate", title: "Skate Deck", topic: .street, paper: 0xAECCFF,
        palette: [0xFF663D, 0xFFC943, 0xA14082, 0x574ABF, 0x52E3C0, 0x323344],
        steps: [
            "Draw a tall pill shape. Keep both long sides parallel.",
            "At the top and bottom, add two pairs of round wheels.",
            "Connect each pair with a metal bar. Put a circle in the middle.",
            "Fill the center with a sun. Use sharp angles for the mountain peaks.",
            "Add a wavy stripe beneath the peaks and a short line on either side."
        ], parts: [
            patch(1, 0x573B96, "M 92 81 C 92 -4 228 -4 228 81 L 228 239 C 228 323 92 323 92 239 Z", 5),
            shine(0x9264D4, "M 106 81 Q 108 33 159 30 L 100 125 Z M 219 176 L 166 295 Q 220 283 219 231 Z"),
            patch(4, 0xFF6944, "M 95 119 L 225 119 L 225 194 L 95 194 Z", 4),
            oval(4, 0xFFDF55, 166, 152, 28, 28, 4),
            patch(4, 0x40335F, "M 94 185 L 130 140 L 161 171 L 188 149 L 226 179 L 226 200 L 94 200 Z", 4),
            shine(0xFFB7CF, "M 106 179 L 130 145 L 140 156 L 128 153 Z M 167 172 L 187 154 L 200 162 L 189 161 Z"),
            patch(5, 0x56E4BF, "M 94 177 Q 118 166 162 185 Q 194 198 226 173 L 226 188 Q 206 217 160 202 Q 123 185 94 197 Z", 4),
            line(5, "M 101 163 L 114 150 M 204 150 L 219 162", 4),
            shine(0x54E8CB, "M 141 45 L 184 45 M 148 36 L 176 36 M 143 275 L 182 275 M 148 283 L 174 283", 5)
        ] + [85, 235].flatMap { y in
            [patch(3, 0xC5C7DA, "M 86 \(y-8) L 234 \(y-8) L 234 \(y+8) L 86 \(y+8) Z", 4),
             oval(3, 0x667293, 160, Double(y), 20, 20, 4), dot(3, 160, Double(y), 6),
             oval(2, 0xFFC943, 100, Double(y), 17, 26, 5), oval(2, 0xFFC943, 220, Double(y), 17, 26, 5)]
        }, showConstruction: true
    )
}
