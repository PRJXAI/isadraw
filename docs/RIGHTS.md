# Rights and release review

**Scope:** private source sharing and internal testing. This is a practical inventory, not legal clearance or permission to distribute worldwide. Providing access to this repository does not grant an open-source license. Do not publish a public fork, package or store listing without the project owner's authorization and a territory-specific review.

## What the repository contains

- The SwiftUI/PencilKit app uses Apple system frameworks. No external package dependency, standalone font, sound recording or music file is included. SF Symbols and system type are used through platform APIs, not distributed as symbol or font libraries. The application icon, brush mark and grain are project graphics in `IsaDraw/Assets.xcassets`. The design reference in the README is a link, not an imported design kit, endorsement or license.
- `IsaDraw/Art/` defines the linework and paint regions in Swift. Fashion dolls use custom faces, costumes, poses and props. No branded doll assets, licensed characters, packaging or product logos are included. Keep titles, search terms and promotion independent of toy franchises. Do not imply affiliation with museums, artists' estates or Apple.
- `Library.png` is a rendering of the design catalog. `Preview.png` and `docs/screenshots/` illustrate the actual app with test content. Don't commit a real child's drawings, photo library, provisioning data or device logs. Sample PDF exports are local, not repository assets.
- The code, artwork and documentation were developed with AI assistance. Confirm contributor rights and the applicable tool terms before commercial distribution. Check name, icon and design similarity, including trademarks in each planned market; this inventory is not a trademark search.

## Museum studies

`IsaDraw/Art/ArtMuseum.swift` contains simplified vector studies, not museum scans, photographs, or downloadable reproductions. Each has an artist credit in the catalog, editor and PDF. Titles below are the English lesson titles, not an assertion of an exact edition. Artist death years are included for initial term screening.

| Artist (died) | Studies |
| --- | --- |
| Leonardo da Vinci (1519) | Mona Lisa |
| Johannes Vermeer (1675) | Girl & a Pearl Earring |
| Katsushika Hokusai (1849) | The Great Wave |
| Vincent van Gogh (1890) | The Starry Night; Sunflowers; The Bedroom |
| Paul Cézanne (1906) | The Basket of Apples |
| Henri Rousseau (1910) | The Sleeping Gypsy |
| Franz Marc (1916) | Blue Horse I |
| Gustav Klimt (1918) | Adele Bloch-Bauer I |
| Claude Monet (1926) | Japanese Footbridge; Impression, Sunrise |
| Mary Cassatt (1926) | The Boating Party |
| Paul Klee (1940) | Cat and Bird |
| Edvard Munch (1944) | The Scream |
| Wassily Kandinsky (1944) | Composition VIII |
| Piet Mondrian (1944) | Tableau I |

All listed artists died by 1944. The ordinary EU economic-rights term is life plus 70 years, with calendar-year counting. Longer national or transitional rules can apply. See [Directive 2006/116/EC, Articles 1, 8 and 10](https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32006L0116) and [Spain's fourth transitional provision](https://www.boe.es/buscar/act.php?id=BOE-A-1996-8930#dtcuarta). A previous fish still-life reference was removed rather than relying on the ordinary term. The submarine illustration in `Worlds.swift` retains the historical `masters-goldfish` key for saved drawings; its backdrop is different.

Before external distribution, confirm the work, version, first publication and local term in each market, including [U.S. duration rules](https://www.copyright.gov/circs/circ15a.pdf). Check moral rights, cultural-heritage restrictions and any separate reproduction terms. Attribution is not a substitute for permission. Exclude a work or market if rights cannot be established.

## Privacy and App Store gates

- Drawings, page styles, fills and lesson progress are in the app's local Documents folder. The operating system may include them in backups. Favorites and the language choice use app-only defaults. No account, ad SDK, tracking or developer-operated upload is implemented. Sharing an image or PDF is user-initiated through the system share sheet. Recipients can retain their own copies.
- `IsaDraw/PrivacyInfo.xcprivacy` declares no tracking or collected data types and lists app-only UserDefaults access (`CA92.1`). Recheck every API and dependency against [Apple's required-reason API documentation](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api) and inspect the signed archive's privacy report before a release.
- **Not cleared for App Store submission.** Supply an accurate, accessible privacy policy in the app and App Store Connect, review the audience and age rating, and assess applicable children's privacy laws. For the Kids Category, review sharing and other exits from the app and add any required parental gates before distribution. The current share sheet is not parent-gated. Do not claim Kids Category approval. See [Apple's review guidelines](https://developer.apple.com/app-store/review/guidelines/) §§1.3, 2.3, 4.1, 5.1 and 5.2.
