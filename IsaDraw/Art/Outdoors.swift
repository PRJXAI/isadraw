import SwiftUI

extension Design {
    static let wave = Design(
        id: "wave", title: "Sunset Wave", topic: .outdoors, paper: 0xFFCE8B,
        palette: [0xFF5837, 0xFFAB54, 0xFFDE97, 0x36DACF, 0x168AB9, 0x2744A2],
        steps: [
            "Draw a big circle for the sky. Leave the bottom open for the sea.",
            "Add a low sun. Run two thin clouds across the sky.",
            "Sweep a wave up from the left. Curl the tip back like a hook.",
            "Trace the top of the wave with a wobbly line of foam.",
            "Echo the curve with two more stripes. Let them get wider at the bottom.",
            "Splash a few drops around the curl. Draw two birds with bent wings."
        ],
        parts: [
            oval(1, 0xFF9855, 159, 158, 128, 128, 5),
            shine(0xFFBB65, "M 34 162 L 283 162 Q 275 274 167 280 Q 50 277 34 162 Z"),
            oval(2, 0xFF512F, 110, 125, 53, 53, 4),
            shine(0xFF7746, "M 62 142 L 158 142 Q 111 209 62 142 Z"),
            patch(2, 0xFFF0CB, "M 64 118 Q 68 108 81 110 Q 89 99 100 110 L 132 118 Z", 3),
            patch(2, 0xFFF0CB, "M 191 88 L 211 81 Q 220 65 233 80 Q 252 78 258 88 Z", 3),
            patch(3, 0x44DFD0, "M 20 195 Q 101 212 148 157 C 190 101 270 101 284 169 C 255 138 208 173 229 206 Q 246 230 280 211 Q 252 281 175 287 Q 69 297 20 195 Z", 5),
            shine(0x1AA8C9, "M 52 222 Q 109 237 182 164 Q 212 135 241 140 Q 180 173 201 219 Q 212 248 269 224 Q 174 341 52 222 Z"),
            patch(4, 0xFFFAE9, "M 21 196 Q 43 178 62 191 Q 71 181 86 187 Q 95 170 114 173 Q 116 156 138 157 Q 137 132 161 134 Q 166 112 189 116 Q 205 94 222 108 Q 241 91 257 111 Q 280 104 284 127 Q 307 130 300 152 Q 311 175 285 187 Q 294 160 273 164 Q 249 162 251 180 Q 231 170 248 152 C 217 162 222 135 195 153 C 156 176 122 236 21 196 Z", 4.5),
            shine(0xC0F6E8, "M 44 198 Q 101 209 157 157 Q 111 219 44 198 Z M 165 150 Q 204 115 227 131 Q 196 127 165 150 Z"),
            patch(5, 0x227CD4, "M 56 239 C 121 254 166 195 193 174 Q 140 270 88 261 Z", 4),
            patch(5, 0x2846A8, "M 104 271 C 169 264 178 229 190 208 Q 203 261 272 224 Q 216 316 104 271 Z", 4),
            shine(0x63DFF5, "M 145 275 Q 175 264 184 249 M 190 265 Q 217 271 243 248", 4),
            shine(snow, "M 134 234 Q 101 253 80 248 M 200 171 Q 180 191 177 205", 3),
            oval(6, snow, 274, 191, 6, 8, 3.5), oval(6, snow, 264, 99, 5, 5, 3.5),
            line(6, "M 140 67 L 152 72 L 162 63 M 165 91 L 173 94 L 181 87", 4)
        ]
    )

    static let fox = Design(
        id: "fox", title: "Wild Fox", topic: .animals, paper: 0x9FE2C5,
        palette: [0xF45E36, 0xFF973C, 0xFAB636, 0xFFE6C9, 0x482842, 0xBE3936],
        steps: [
            "Start with a wide diamond for the head. Stretch the bottom point down.",
            "Draw two pointed ears. Leave a slim border around each inner ear.",
            "Add sharp tufts of fur on the cheeks. Join them at the chin.",
            "Draw a long V from the forehead down to the nose.",
            "Add two slanted eyes and a dark triangular nose. Try a fierce expression!"
        ],
        parts: [
            patch(2, 0xFB8236, "M 56 149 L 31 33 L 132 99 Z", 5),
            patch(2, 0xFB8236, "M 264 149 L 289 33 L 188 99 Z", 5),
            patch(2, 0x472844, "M 68 131 L 49 58 L 112 101 Z", 4),
            patch(2, 0x472844, "M 252 131 L 271 58 L 208 101 Z", 4),
            shine(0xFCB289, "M 71 120 L 60 82 L 78 102 L 76 90 L 94 106 Z M 249 120 L 260 82 L 242 102 L 244 90 L 226 106 Z"),
            patch(1, 0xFF782C, "M 22 167 L 89 95 L 160 72 L 231 95 L 298 167 L 160 280 Z", 6),
            shine(0xF34B26, "M 33 161 L 92 103 L 127 164 Z M 287 161 L 228 103 L 193 164 Z"),
            shine(0xFFD063, "M 101 97 L 152 78 L 123 126 Z M 219 97 L 168 78 L 197 126 Z"),
            patch(3, 0xFFF1CF, "M 22 167 L 65 163 L 55 145 L 110 175 L 131 166 L 160 232 L 189 166 L 210 175 L 265 145 L 255 163 L 298 167 L 260 199 L 279 198 L 160 280 L 41 198 L 60 199 Z", 4.5),
            shine(0xF9BD80, "M 48 176 L 99 180 L 147 245 L 84 198 L 100 204 Z M 272 176 L 221 180 L 173 245 L 236 198 L 220 204 Z"),
            patch(4, 0xFF9B35, "M 96 119 L 143 147 L 160 113 L 177 147 L 224 119 L 160 249 Z", 4),
            shine(0xFF661D, "M 116 135 L 149 161 L 160 127 L 171 161 L 204 135 L 160 227 Z"),
            patch(5, 0xFFCA49, "M 86 154 Q 114 150 136 178 Q 103 184 86 154 Z", 5),
            patch(5, 0xFFCA49, "M 234 154 Q 206 150 184 178 Q 217 184 234 154 Z", 5),
            dot(5, 115, 166, 5, 8), dot(5, 205, 166, 5, 8),
            patch(5, 0x30253D, "M 137 230 Q 160 219 183 230 L 160 253 Z", 4.5),
            line(5, "M 160 250 L 160 263 M 150 266 L 160 261 L 170 266", 3.5),
            shine(snow, "M 150 231 L 166 230", 3)
        ], showConstruction: true
    )

    static let butterfly = Design(
        id: "morpho", title: "Blue Morpho", topic: .outdoors, paper: 0xFFB2CB,
        palette: [0x5C4EF6, 0x2BB9FF, 0xB67AFF, 0x282740, 0x70F1EE, 0xFF6698],
        steps: [
            "Draw a narrow body down the middle. Add two curled antennae.",
            "Stretch two big wings up and out, like sails.",
            "Make a smaller pair below. Curve the tips into little tails.",
            "Repeat the wing shapes inside the edges. Keep the borders thick.",
            "Fan out lines from the center. Try to mirror them on both sides.",
            "Decorate the tips with spots. Invent a pattern for each wing."
        ],
        parts: [
            oval(1, 0x27243F, 160, 173, 10, 78, 4),
            line(1, "M 160 99 Q 150 62 130 58 M 160 99 Q 170 62 190 58", 4), dot(1, 130, 58, 4), dot(1, 190, 58, 4)
        ] + butterflyWings, showConstruction: true
    )

    private static let butterflyWings: [Part] = {
        let left: [Part] = [
            patch(3, 0x292644, "M 150 167 C 52 136 20 220 92 250 L 103 278 Q 121 253 128 257 Q 154 244 150 167 Z", 5),
            patch(4, 0x9974FF, "M 147 175 C 61 153 49 218 101 236 Q 138 252 147 175 Z", 4),
            patch(2, 0x302544, "M 150 160 C 123 84 49 35 21 46 Q 24 118 48 159 Q 67 193 150 178 Z", 5),
            patch(4, 0x4777FC, "M 148 162 Q 111 86 47 67 C 51 149 73 176 148 173 Z", 4),
            shine(0x42DBFF, "M 51 74 Q 92 94 120 132 L 61 126 Z M 85 131 L 132 153 L 80 149 Z"),
            shine(0x6E40EF, "M 145 186 L 87 223 Q 122 249 145 186 Z"),
            line(5, "M 147 169 L 55 113 M 87 133 L 77 84 M 148 165 L 74 148 M 143 180 L 77 200 M 147 185 L 107 234", 3),
            oval(6, 0x70F1EE, 60, 153, 5, 6, 2.5), oval(6, snow, 49, 132, 4, 5, 2.5),
            oval(6, 0x41DFFF, 108, 249, 5, 6, 3), oval(6, 0xFF8A96, 95, 209, 10, 10, 4)
        ]
        return left + left.map { part in
            let mirrored = part.path.applying(CGAffineTransform(a: -1, b: 0, c: 0, d: 1, tx: 320, ty: 0))
            return Part(step: part.step, path: mirrored, kind: part.kind, color: part.color, weight: part.weight)
        }
    }()

    static let crane = Design(
        id: "crane", title: "Paper Crane", topic: .outdoors, paper: 0xFFB2AB,
        palette: [0xEA315E, 0xFF7065, 0xFF9A63, 0xB82E66, 0x704091, 0xFFF2BC],
        steps: [
            "Start with an upside-down triangle for the body.",
            "Stretch the left side into a neck. Fold the point down to make the beak.",
            "Make a long, sharp tail. Draw a narrow wing behind the body.",
            "Open the front wing wide. Join the tip to the body with a fold line."
        ],
        parts: [
            patch(3, 0xC23560, "M 181 172 L 301 80 L 218 204 Z", 4),
            patch(3, 0xFF956F, "M 108 189 L 93 47 L 192 179 Z", 4),
            shine(0xEB4B60, "M 118 172 L 99 62 L 164 161 Z"),
            patch(2, 0xFF6B60, "M 94 211 L 45 97 L 134 189 Z", 4),
            patch(2, 0xFFF1C2, "M 45 97 L 20 146 L 60 115 Z", 4),
            patch(1, 0xDD365C, "M 91 205 L 232 166 L 150 267 Z", 5),
            patch(4, 0xFF9167, "M 91 205 L 262 35 L 190 217 L 150 267 Z", 5),
            patch(4, 0xFF4261, "M 150 267 L 262 35 L 190 217 Z", 4),
            shine(0xFFD499, "M 106 199 L 244 58 L 131 205 Z")
        ]
    )
}
