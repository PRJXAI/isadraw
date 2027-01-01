extension Design {
    static let dino = Design(
        id: "dino", title: "Little Dino", topic: .animals, paper: 0xC6F3DE,
        palette: [0x56D3A1, 0x1CAE87, 0xEEFF9C, 0xFF9074, 0xFFCB47, 0x4FA9FF],
        steps: ["Draw a big bean shape for the head. Leave a gap for the neck.", "From the chin, draw a round belly. Curl a long tail out behind it.", "Add two chunky feet. Draw a little U for each arm.", "Draw a row of rounded triangles along the spine.", "Give your dino a shiny eye, a nostril and a huge grin.", "Curve a line around the tummy. Add spots and a few sparkles!"],
        parts: [
            patch(4, 0xFF925B, "M 128 87 Q 123 31 154 30 Q 171 31 183 66 Z"),
            patch(4, 0xFF925B, "M 100 120 Q 62 81 85 65 Q 99 53 130 78 Z"),
            patch(4, 0xFF925B, "M 104 161 Q 57 155 63 129 Q 67 114 99 113 Z"),
            patch(4, 0xFF925B, "M 92 209 Q 55 193 68 174 Q 76 165 99 174 Z"),
            patch(3, 0x48C79D, "M 204 183 Q 246 167 237 190 Q 233 207 206 212 Z"),
            patch(3, 0x48C79D, "M 158 250 L 169 274 Q 172 281 208 276 Q 222 273 208 250 L 204 231 Z"),
            patch(2, 0x5AD6A2, "M 105 145 C 89 179 108 256 35 212 Q 21 205 28 222 Q 45 271 131 265 Q 248 277 204 158 Z", 7, region: -2),
            patch(6, 0xE7FF9F, "M 194 171 Q 154 218 175 261 Q 230 251 204 158 Z", 4),
            patch(3, 0x5AD6A2, "M 140 229 Q 111 228 112 259 L 113 274 Q 116 287 157 281 Q 170 273 150 260", region: -2),
            line(3, "M 141 279 L 141 273 M 191 276 L 191 270", 3.5),
            patch(1, 0x5AD6A2, "M 99 169 C 73 107 110 46 182 48 Q 236 47 245 92 C 292 93 305 154 260 172 C 234 184 187 179 167 173", 7, region: -2),
            shine(0xB9F7CF, "M 121 91 Q 134 69 168 65", 9), spot(0xB9F7CF, 185, 64, 5, 5),
            spot(0x2BB58D, 113, 179, 7, 9), spot(0x2BB58D, 125, 196, 4, 5), spot(0x2BB58D, 108, 208, 6, 6),
            patch(3, 0x5AD6A2, "M 143 191 Q 141 207 162 215 Q 190 219 169 195", 5, region: -2),
            spot(0xFF9480, 157, 145, 19, 10),
            patch(5, 0xFF858D, "M 200 138 Q 221 146 245 136 Q 227 177 200 138 Z", 5),
            dot(5, 257, 116, 4, 5), line(5, "M 153 94 Q 159 88 168 90", 4),
            twinkle(6, 49, 96, 17), twinkle(6, 267, 214, 19), twinkle(6, 242, 240, 10, snow),
            oval(6, 0x30AE89, 128, 132, 7, 6, 3), oval(6, 0x30AE89, 119, 113, 5, 5, 3)
        ] + eye(5, 175, 117, 12)
    )

    static let pup = Design(
        id: "pup", title: "Happy Pup", topic: .animals, paper: 0xFFE2B8,
        palette: [0xE69152, 0xB46542, 0xFFE3AE, 0xFF899A, 0x6CE1BD, 0x599DF7],
        steps: ["Draw the curved top and bottom of the head. Leave space for ears.", "Add a floppy ear on each side of the head.", "Draw two round cheeks that meet below the eyes.", "Add a triangular nose and let a little tongue peek out.", "Draw two shiny eyes and small eyebrows.", "Finish with a collar and a round tag. Put an initial on it!"],
        parts: [
            patch(6, 0x6CE1BD, "M 94 204 L 99 249 Q 160 275 221 249 L 226 204 Z"),
            oval(6, 0xFFD04F, 160, 260, 22, 22), spot(snow, 153, 253, 5, 5),
            patch(1, 0xF5A85F, "M 53 150 C 49 15 271 15 267 150 C 278 226 224 238 160 238 C 81 238 42 220 53 150 Z", 7),
            patch(2, 0xB96B4A, "M 112 62 C 89 26 45 47 25 134 C 21 160 62 182 72 157 Q 79 94 112 62 Z"),
            patch(2, 0xB96B4A, "M 208 62 C 231 26 275 47 295 134 C 299 160 258 182 248 157 Q 241 94 208 62 Z"),
            shine(0xFFE2A7, "M 150 53 Q 144 106 108 157 L 205 157 Q 174 104 172 53 Z"),
            spot(0xFF867F, 89, 165, 16, 10), spot(0xFF867F, 231, 165, 16, 10),
            patch(3, 0xFFF2D7, "M 160 146 C 124 120 62 209 120 219 Q 144 223 160 209 Q 176 223 200 219 C 258 209 196 120 160 146 Z", 5, region: -2),
            patch(4, 0xFF8194, "M 142 184 L 178 184 C 194 247 126 247 142 184 Z", 5),
            patch(3, 0xFFF2D7, "M 122 179 Q 140 201 160 180 Q 180 201 198 179", 6, region: -2),
            patch(4, 0x32304A, "M 144 159 Q 139 147 160 148 Q 181 147 176 159 Q 160 179 144 159 Z", 5),
            line(4, "M 160 170 L 160 180 M 160 192 L 160 203", 4),
            line(5, "M 96 105 Q 107 95 120 100 M 200 100 Q 213 95 224 105")
        ] + eye(5, 111, 130, 12) + eye(5, 209, 130, 12)
    )

    static let bunny = Design(
        id: "bunny", title: "Moon Bunny", topic: .animals, paper: 0xE1D9FF,
        palette: [0xFCA0C6, 0xFFDAEA, 0x9C7BEA, 0xFFD74A, 0x4CD7BB, 0x7FCCFF],
        steps: ["Make a marshmallow shape for the head.", "Draw long ears, each with a smaller loop inside.", "Draw a little body with two oval feet.", "Add a smile and oval eyes. Try a wink instead!", "Build a crescent with two curves. Add a paw on each side."],
        parts: [
            oval(3, snow, 161, 228, 70, 61),
            patch(2, snow, "M 81 136 C 17 10 104 -26 133 106 Z"),
            patch(2, 0xFFA8C1, "M 95 110 C 57 32 91 22 117 107 Z", 4),
            patch(2, snow, "M 182 110 C 209 -27 302 12 237 138 Z"),
            patch(2, 0xFFA8C1, "M 201 109 C 235 12 266 58 221 115 Z", 4),
            patch(1, snow, "M 64 142 Q 78 90 159 90 Q 241 90 256 142 C 289 244 35 245 64 142 Z", 7),
            spot(0xFF9BBD, 100, 177, 16, 9), spot(0xFF9BBD, 218, 177, 16, 9),
            line(4, "M 143 170 Q 150 181 159 169 Q 168 181 175 170 M 199 148 L 211 155 L 199 162", 5),
            dot(4, 159, 164, 4), oval(3, snow, 112, 269, 31, 26), oval(3, snow, 211, 269, 31, 26),
            patch(5, 0xFFD94D, "M 178 199 C 126 200 116 270 167 281 Q 211 288 221 242 C 192 265 151 230 178 199 Z"),
            oval(5, snow, 110, 228, 23, 18, 5), oval(5, snow, 209, 228, 23, 18, 5)
        ] + eye(4, 118, 154, 10)
    )
}
