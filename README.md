# IsaDraw

A SwiftUI and PencilKit sketchbook for iPhone and iPad (iOS 17+). It runs offline with no accounts, ads, external services or package installation.

[Build and test](docs/BUILDING.md) · [Install and distribute](docs/DISTRIBUTION.md) · [Rights and privacy review](docs/RIGHTS.md) · [All 210 designs](Library.png)

![IsaDraw: bilingual home, a guided study, notebook and coloring tools](Preview.png)

## Quick start

On a Mac with full Xcode 16.3+ installed, open Xcode once to complete setup. From this checkout:

```sh
make setup
make build
open IsaDraw.xcodeproj
```

Select **IsaDraw** and an iOS 17+ simulator, then press **⌘R**. Run `make test` for both simulator families or `make screenshots` to regenerate the captures below. No signing account is needed for simulators. Physical installs require [local signing settings](docs/DISTRIBUTION.md). This is an internal development build, not a cleared App Store release.

## Italiano / English

Al primo avvio, IsaDraw segue la lingua del dispositivo. Tocca il **globo in alto nella Home** per scegliere **Sistema**, **Italiano** o **English**. La scelta vale subito, anche per istruzioni e schede PDF, e rimane attiva alla riapertura. Per copiare sul foglio scegli **Disegna su carta**; per disegnare a mano libera su più pagine scegli **Quaderno**.

IsaDraw follows the device’s preferred supported language, defaulting to English if neither language matches. Tap the **globe** on Home to switch immediately or return to **System**. The preference is local. System panels such as the iOS share sheet use the device’s own localization.

## Try it

- **Learn** and **Color** share 210 designs: 48 animals, 40 original fashion dolls with gadgets, 41 environments, 28 fractals, 24 abstract compositions, 17 studies of famous artworks, and 12 street, nature, space and food designs. Filter by subject or search by title, artist or gadget. Tap a heart to keep a favorite.
- **Learn:** follow the animated blue lines. Replay, hide or show the guide, move between steps and check the finished color example. The guide never becomes part of the child’s artwork.
- **Draw on paper:** copy the blue lines onto a real sheet. Jump directly to a step or go backward and forward. Pinch or use **− / +** to zoom up to 5× and drag to inspect a detail. The view stays focused across steps and rotation. Double-tap to zoom or reset, or tap the magnification to fit the picture.
- **Color:** tap regions with **Fill**. Choose white to reset a region. Use the other tools to draw by hand, and the eraser to remove strokes. The outline stays intact.
- **Free draw:** draw with a finger or compatible Apple Pencil. Switch between pencil, pen, marker, crayon and eraser. Adjust width, choose a swatch or open the color wheel.
- **Notebook:** write or draw on blank, lined, squared or dotted pages. Change the paper independently of the ink. Use the arrows to turn pages and **New page** to append one. Each page has its own saved drawing. Tool settings follow you between pages; undo never crosses a page boundary.
- **My art:** reopen drawings, individual notebook pages and lesson progress saved on this device. The editor’s **…** menu offers sharing and printable lesson or coloring PDFs. Nothing is sent automatically.

## Simulator screenshots

| iPhone · Home | Notebook | Coloring |
| --- | --- | --- |
| ![Italian home](docs/screenshots/iphone-home.png) | ![Lined notebook page](docs/screenshots/iphone-notebook.png) | ![Sunset Wave in color](docs/screenshots/iphone-coloring.png) |

| iPad · Search and browse | Draw on paper |
| --- | --- |
| ![Library with illustrated tiles](docs/screenshots/ipad-library.png) | ![Starry Night paper lesson in Italian](docs/screenshots/ipad-paper.png) |

## Artwork and storage

`IsaDraw/Art/` holds the vector paths, palettes and instructions used for previews, step guides, coloring areas and printouts. Museum studies are simplified redrawings with artist credits. Doll characters and props are original. `IsaDraw/Language.swift` resolves the language; the English source strings double as lookup keys for `IsaDraw/it.lproj/Localizable.strings`.

Each sketch is an individual file in the app’s Documents folder, storing PencilKit data, region colors and progress. Design IDs and paint-region order are persistent identifiers; preserve both when updating artwork. Removing the app removes its local sketchbook.

[Refero’s Promova and IFTTT roundup](https://refero.design/blog/weekly-design-inspiration-ifttt-promova-cosmos/) informed the bold type, contrast and split poster layout. The graphite surround and lime controls are separate from the white drawing surface and printed worksheets.
