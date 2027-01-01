extension Design {
    static let sundae = Design(
        id: "sundae", title: "Berry Swirl", topic: .treats, paper: 0xFFD8E5,
        palette: [0xFF88B4, 0xFF5679, 0xFFCE8A, 0xAA654F, 0x7CE2CE, 0xA48AF5],
        steps: ["Make a long upside-down triangle. Round off its point.", "Cross pairs of slanted lines to make a waffle pattern.", "Pile a scoop on top. Try a wavy edge with a long drip.", "Add a smaller swirl and top it with a cherry.", "Draw a happy face. Finish with sprinkles and sparkles!"],
        parts: [
            patch(1, 0xFFCA78, "M 83 152 L 237 152 L 170 288 Q 160 304 150 288 Z", 7),
            shine(0xE89650, "M 99 178 L 219 179 L 161 294 L 177 206 Q 137 216 110 202 Z"),
            line(2, "M 101 188 L 186 251 M 143 175 L 203 218 M 219 188 L 134 251 M 178 174 L 116 218", 4),
            patch(4, 0xFFF2CD, "M 85 120 C 75 84 106 64 133 58 Q 160 54 151 35 C 213 54 240 83 234 125 Z"),
            shine(0xFFDBAC, "M 96 113 Q 166 75 212 79 L 232 105 Z"),
            patch(3, 0xFF94BF, "M 68 152 C 65 100 114 83 161 85 C 218 84 247 113 251 154 Q 253 188 221 180 L 221 193 C 221 221 192 221 192 193 L 192 182 Q 161 195 133 182 Q 116 199 96 180 Q 60 185 68 152 Z", 7),
            shine(0xF772A8, "M 75 162 Q 95 179 101 164 Q 118 185 133 169 Q 161 182 196 169 L 197 192 Q 205 214 215 198 L 216 166 Q 236 180 247 158 Q 249 182 218 176 L 218 197 Q 206 222 195 198 L 195 176 Q 158 192 133 177 Q 118 194 97 176 Q 72 182 75 162 Z"),
            line(4, "M 199 52 C 188 36 201 20 221 20 M 191 48 L 198 47"),
            oval(4, 0xFF455D, 193, 62, 24, 23), spot(snow, 185, 55, 6, 5),
            spot(0xFF638B, 102, 156, 13, 7), spot(0xFF638B, 216, 156, 13, 7),
            patch(5, 0xFF5F89, "M 146 146 L 174 146 Q 161 178 146 146 Z", 4.5),
            line(5, "M 98 119 L 110 113 M 133 101 L 137 111 M 174 104 L 163 112 M 195 106 L 204 115 M 219 125 L 227 121", 5),
            shine(0xFFF293, "M 98 119 L 110 113 M 195 106 L 204 115", 6),
            shine(snow, "M 133 101 L 137 111 M 219 125 L 227 121", 6), shine(0x8B77ED, "M 174 104 L 163 112", 6),
            twinkle(5, 51, 101, 19, snow), twinkle(5, 263, 211, 16), twinkle(5, 61, 216, 12)
        ] + eye(5, 119, 139, 9.5) + eye(5, 201, 139, 9.5)
    )

    static let tea = Design(
        id: "tea", title: "Boba Tea", topic: .treats, paper: 0xFFEAB2,
        palette: [0xB688EC, 0xFF88B4, 0xFFDB78, 0x593E72, 0x7CE2CE, 0x8653CB],
        steps: ["Draw a tall cup. Let the sides lean in near the base.", "Top the cup with a thick rim and a dome.", "Pop in a straw at an angle. Add a wavy milk line.", "Draw big shiny eyes and a little smile.", "Drop circles of different sizes into the bottom for boba."],
        parts: [
            patch(1, 0xD5ABFF, "M 70 110 L 250 110 L 232 263 Q 229 283 207 283 L 113 283 Q 91 283 88 263 Z", 7),
            shine(0xB383E1, "M 216 122 L 244 122 L 227 266 L 206 280 Z"),
            patch(3, 0xFFF8D6, "M 70 111 L 249 111 L 245 137 C 198 116 155 164 74 140 Z", 5),
            patch(3, 0xFF86A5, "M 180 72 L 207 22 L 233 33 L 204 93 Z"),
            patch(2, 0xFFF8D6, "M 81 110 Q 89 47 161 47 Q 234 47 239 110 Z"),
            patch(2, 0xFF86A5, "M 65 96 L 255 96 Q 275 109 255 122 L 65 122 Q 45 109 65 96 Z"),
            shine(snow, "M 104 84 Q 114 71 135 66 M 80 108 L 121 108 M 105 165 L 112 216", 7),
            line(4, "M 144 187 Q 160 206 176 187"), spot(0xFF8FBB, 113, 201, 12, 8), spot(0xFF8FBB, 208, 201, 12, 8),
            oval(5, 0x63416F, 117, 251, 14, 14, 4), oval(5, 0x63416F, 143, 226, 11, 11, 4),
            oval(5, 0x63416F, 158, 259, 14, 14, 4), oval(5, 0x63416F, 181, 232, 15, 15, 4),
            oval(5, 0x63416F, 206, 259, 12, 12, 4), oval(5, 0x63416F, 214, 224, 9, 9, 4)
        ] + eye(4, 125, 179, 10) + eye(4, 196, 179, 10)
    )

    static let melon = Design(
        id: "melon", title: "Melon Pop", topic: .treats, paper: 0xCBF2F1,
        palette: [0xFF6374, 0xF493B1, 0x96E87A, 0x37B388, 0xFFD084, 0x63DFFF],
        steps: ["Draw a rectangle with a curved top, like a doorway.", "Give your ice pop a stick with a rounded end.", "Draw two wavy lines across the bottom to make the rind.", "Add little seed shapes and a face. Make one eye wink!"],
        parts: [
            patch(2, 0xFFD084, "M 139 222 L 181 222 L 181 274 C 181 304 139 304 139 274 Z"),
            patch(1, 0xFF697E, "M 74 112 C 74 -1 246 -1 246 112 L 246 205 Q 246 233 218 233 L 102 233 Q 74 233 74 205 Z", 7),
            patch(3, 0xC0F489, "M 74 172 C 120 153 197 196 246 172 L 246 203 L 74 203 Z", 5),
            patch(3, 0x44C28D, "M 74 196 C 120 177 197 220 246 196 L 246 208 Q 246 233 218 233 L 102 233 Q 74 233 74 208 Z"),
            line(4, "M 145 137 Q 158 154 175 137 M 192 115 L 207 123 L 193 130"),
            spot(0xFF4771, 105, 145, 12, 7), spot(0xFF4771, 210, 145, 12, 7),
            dot(4, 128, 79, 5, 8), dot(4, 185, 86, 5, 8), dot(4, 164, 57, 5, 8),
            shine(0xFFADB9, "M 91 111 Q 92 70 127 54", 10), twinkle(4, 267, 83, 18), twinkle(4, 55, 214, 16)
        ] + eye(4, 122, 122, 9)
    )
}
