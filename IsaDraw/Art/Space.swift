extension Design {
    static let spaceCat = Design(
        id: "space-cat", title: "Space Cat", topic: .space, paper: 0xBCE7FF,
        palette: [0xFFA638, 0xFFDE74, 0xFF8293, 0x95E3FF, 0x497BFF, 0x9272E8],
        steps: [
            "Draw a big round helmet. Leave room below for the suit.",
            "Nest a smaller circle inside. Add a pad on each side.",
            "Make a wide cat face with two pointy ears. Curve the cheeks.",
            "Space the eyes apart. Add a tiny nose, a smile and whiskers.",
            "Draw a short space suit with two floating boots and paws.",
            "Curl a striped tail up one side. Give the suit a control panel!"
        ],
        parts: [
            patch(6, 0xFFA238, "M 195 232 C 226 249 252 239 256 212 C 258 197 279 197 282 213 C 288 255 247 277 199 260 Z"),
            patch(6, 0xFFDA74, "M 252 225 Q 255 219 256 212 C 258 197 279 197 282 213 Q 283 225 280 232 Q 265 224 252 225 Z", 4),
            patch(6, 0xE97728, "M 231 241 L 242 234 L 263 253 L 249 260 Z", 4),
            patch(5, snow, "M 109 173 C 104 202 95 226 119 254 C 143 277 204 273 214 247 Q 225 213 199 172 Z", region: -2),
            shine(0xB6D7FF, "M 108 191 Q 136 229 208 210 L 201 189 Z"),
            patch(5, snow, "M 112 185 C 89 190 78 203 54 191 C 28 178 23 203 33 218 C 43 237 88 243 113 223", region: -2),
            patch(5, 0x5788FF, "M 65 195 Q 53 212 56 232 L 72 234 Q 70 213 82 196 Z", 5),
            shine(0xB6D7FF, "M 33 208 Q 43 218 52 218 L 52 227 Q 38 224 33 208 Z"),
            patch(5, snow, "M 193 186 Q 222 173 233 156 L 245 116 L 286 136 Q 276 200 215 214", region: -2),
            patch(5, 0x5788FF, "M 230 160 L 237 143 L 281 159 L 273 176 Z", 5),
            patch(5, snow, "M 235 146 C 224 136 225 118 235 118 Q 239 117 243 121 C 245 93 266 90 282 105 C 299 117 290 145 277 158 Z"),
            oval(5, 0xFF98A7, 263, 137, 11, 9, 3.5),
            spot(0xFF93A8, 257, 117, 4, 5), spot(0xFF93A8, 270, 114, 4, 5), spot(0xFF93A8, 280, 123, 4, 5),
            patch(5, snow, "M 120 237 Q 93 238 84 260 C 72 287 105 307 129 288 L 148 263", region: -2),
            patch(5, 0x5683FF, "M 124 257 C 108 243 82 249 82 273 C 81 297 108 303 123 289 Q 140 270 124 257 Z", 5),
            shine(0x9CC8FF, "M 92 268 Q 99 256 111 260", 5),
            patch(5, snow, "M 170 264 Q 175 302 203 301 C 242 303 245 255 207 238", region: -2),
            patch(5, 0x5683FF, "M 184 285 C 175 261 193 246 213 253 C 235 260 238 290 218 299 Q 196 309 184 285 Z", 5),
            shine(0x9CC8FF, "M 195 265 Q 205 258 215 267", 5),
            patch(6, 0x5485FF, "M 131 212 L 177 212 Q 182 212 182 218 L 182 234 Q 182 239 177 239 L 131 239 Q 126 239 126 234 L 126 217 Q 126 212 131 212 Z", 4.5),
            spot(0xFFF599, 139, 225, 6, 6), shine(snow, "M 154 225 L 171 225", 5),
            oval(2, 0x5788FF, 45, 114, 19, 30), oval(2, 0x5788FF, 241, 114, 19, 30),
            oval(1, snow, 143, 111, 102, 94, 7),
            shine(0xBDDAFF, "M 52 142 C 82 195 212 200 241 116 C 235 212 88 235 52 142 Z"),
            oval(2, 0x8BD8F9, 143, 111, 86, 78, 5),
            shine(0xD6F6FF, "M 62 100 Q 81 32 162 38 Q 76 63 77 146 Q 57 124 62 100 Z"),
            patch(3, 0xFFAB42, "M 79 105 L 81 69 Q 82 54 95 61 L 117 77 Q 142 70 166 77 L 192 60 Q 205 53 206 71 L 208 107 C 237 147 202 183 144 182 C 85 183 49 150 79 105 Z", 5.5),
            shine(0xF47D2D, "M 121 79 L 127 92 Q 130 96 132 90 L 132 77 Z M 137 77 L 142 98 Q 146 103 148 97 L 151 76 Z M 157 78 L 156 92 Q 157 98 162 90 L 168 79 Z"),
            shine(0xFFF0C8, "M 89 163 Q 88 141 117 145 Q 142 127 168 145 Q 198 139 201 161 Q 153 197 89 163 Z"),
            shine(0xFF7788, "M 89 95 L 91 73 L 108 85 Z M 179 85 L 197 72 L 198 96 Z"),
            line(4, "M 74 119 L 85 122 M 72 134 L 82 133 M 201 122 L 213 119 M 203 134 L 215 135", 4),
            spot(0xFF8077, 99, 145, 12, 7), spot(0xFF8077, 186, 145, 12, 7),
            patch(4, 0xFF8894, "M 132 145 Q 143 151 155 145 C 153 165 135 166 132 145 Z", 4),
            line(4, "M 123 142 Q 132 152 143 140 Q 153 152 163 142", 4.5),
            dot(4, 143, 135, 5.5, 4),
            shine(snow, "M 71 77 Q 82 51 115 45", 9), spot(snow, 130, 43, 5, 4),
            shine(snow, "M 215 80 Q 222 87 221 98", 6)
        ] + eye(4, 112, 125, 9) + eye(4, 174, 125, 9)
    )

    static let rocket = Design(
        id: "rocket", title: "Moon Rocket", topic: .space, paper: 0xDCD8FF,
        palette: [0xFF605B, 0xFF9B38, 0xFFDF55, 0x74D7FA, 0x5577EE, 0x9457DF],
        steps: ["Draw two tall curved sides, like an egg. Leave both ends open.", "Join the sides with a pointy cap and a curved bottom band.", "Draw a round window with a smaller circle inside.", "Add a swept wing to each side. Make their tips point down.", "Make a flame with a smaller flame inside it.", "Dot the base with bolts and scatter stars around the ship."],
        parts: [
            patch(5, 0xFFA63F, "M 125 219 Q 111 251 160 299 Q 208 260 195 219 Z"),
            patch(5, 0xFFE04B, "M 142 223 Q 130 245 160 269 Q 185 247 178 223 Z", 4),
            patch(4, 0xFD6468, "M 98 142 Q 37 176 60 243 Q 74 207 118 206 Z"),
            patch(4, 0xFD6468, "M 222 142 Q 283 176 260 243 Q 246 207 202 206 Z"),
            patch(1, snow, "M 104 211 Q 72 94 160 26 Q 248 94 216 211 Q 159 226 104 211 Z", 7),
            shine(0xC4DEF7, "M 187 64 Q 217 162 161 215 L 210 206 Q 237 106 187 64 Z"),
            patch(2, 0xFF6269, "M 111 89 Q 123 54 160 26 Q 196 55 209 89 Q 160 76 111 89 Z"),
            patch(2, 0x5D82FF, "M 100 191 Q 161 202 220 191 L 213 222 Q 160 233 106 222 Z"),
            oval(3, 0xFFCD4A, 160, 138, 40, 40), oval(3, 0x5BBFF3, 160, 138, 26, 26, 5),
            shine(snow, "M 144 141 Q 145 127 158 123", 7), spot(snow, 169, 147, 4, 4),
            dot(6, 126, 209, 4), dot(6, 160, 212, 4), dot(6, 194, 209, 4),
            twinkle(6, 56, 106, 19), twinkle(6, 250, 63, 24), twinkle(6, 266, 109, 13, snow)
        ]
    )

    static let planet = Design(
        id: "saturn", title: "Lazy Planet", topic: .space, paper: 0xCAE6FF,
        palette: [0xB898FA, 0x7962CA, 0xFF9BCD, 0xFFCE38, 0xF98A48, 0x74DEEF],
        steps: ["Draw a big circle. Leave a gap on each side for a ring.", "Sweep a long curved belt across the planet.", "Bend the ends back behind your planet.", "Follow the curve of the ring to make two stripes.", "Try curved lines for sleepy eyes. Add a tiny smile.", "Add a moon and diamond stars for a night sky."],
        parts: [
            patch(3, 0xECA23E, "M 23 205 C 17 158 242 60 290 104 L 298 117 L 46 226 Z"),
            oval(1, 0xB399FF, 160, 159, 102, 102, 7),
            shine(0x9974DF, "M 228 88 C 246 144 199 247 97 231 C 179 300 308 203 228 88 Z"),
            patch(4, 0xFF9BCD, "M 68 115 Q 165 109 202 66 Q 215 71 226 81 Q 175 132 59 139 Q 62 126 68 115 Z", 4),
            patch(4, 0xFF9BCD, "M 108 247 Q 208 234 260 172 L 252 203 Q 206 244 140 259 Z", 4),
            patch(2, 0xFFDA56, "M 24 193 C 18 257 288 147 289 104 C 365 172 9 311 24 193 Z", 6),
            line(5, "M 102 161 Q 115 174 126 156 M 178 142 Q 195 151 200 135 M 145 164 Q 154 172 163 160", 6),
            spot(0xFF8DAA, 107, 180, 13, 7), spot(0xFF8DAA, 210, 156, 13, 7),
            oval(6, 0x72DEEC, 55, 69, 21, 21, 5), spot(snow, 48, 62, 5, 5),
            twinkle(6, 250, 48, 18), twinkle(6, 273, 233, 21), twinkle(6, 58, 263, 15, snow)
        ]
    )
}
