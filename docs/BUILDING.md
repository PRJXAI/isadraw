# Building IsaDraw

## First checkout

Use macOS with **full Xcode 16.3 or later**. The project targets iOS and iPadOS 17+. Install Xcode, open it once to accept Apple's license and finish installing components. Command Line Tools alone do not include the SDKs and Simulator. No CocoaPods, package downloads, Homebrew, third-party Python packages or Apple account are required for simulator builds.

```sh
git clone https://github.com/PRJXAI/isadraw.git
cd isadraw
make setup
make build
```

`make setup` checks the toolchain, creates `build/` and seeds an ignored `Config/Signing.local.xcconfig` **only if missing**. It does not change the global Xcode selection, accept a license, install certificates, or sign into Apple. Use `make help` to list targets. For a different Xcode installation set `DEVELOPER_DIR` before running Make:

```sh
export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
```

For tests or interactive use, install an iOS Simulator runtime under **Xcode → Settings → Components**, or run `make runtime` to request Apple's iOS platform download (several GB). Launch `open IsaDraw.xcodeproj`, select **IsaDraw** and an iPhone or iPad simulator, then press **⌘R**. The UI tests create local drawings, so use disposable simulators for testing.

## Build and verification

| Command | Result |
| --- | --- |
| `make build` | Debug simulator app in `build/simulator/Build/Products/Debug-iphonesimulator/` |
| `make release` | Unsigned device compile in `build/release/Build/Products/Release-iphoneos/`; not installable |
| `make test-iphone` / `make test-ipad` | Unit and UI tests on one fresh simulator; `build/iphone.xcresult` or `build/ipad.xcresult` |
| `make test` | Both families; use `make -j2 test` if the Mac can run both at once |
| `make screenshots` | Run both test suites, then update the five selected PNGs in `docs/screenshots/` |
| `make clean` | Delete `build/`, **including archives and exports**; leaves local signing settings alone |

Tests cover the bilingual catalog, coloring regions, visible lesson strokes, notebook pages and undo, PDF output, mode changes, zoom, rotation and saved drawings. Open an `.xcresult` with Xcode to inspect failures. Test runs replace the previous results for that family. To extract screenshots again without rerunning tests, use `/usr/bin/python3 scripts/screenshots.py` after a successful `make test` with the same Xcode selected. Review the PNGs before committing them. These are documentation images, not App Store upload assets.

`scripts/simulator.py` selects the newest compatible installed runtime, preferring iPhone 17e and iPad Pro 11-inch (M5) if supported. Otherwise it selects a supported model in that family. It creates, boots and removes its own simulator, including after test failures. It does not erase existing devices. If interrupted by a hard shutdown, remove only the leftover **IsaDraw QA** device in Xcode. To pin models, use the identifiers from `xcrun simctl list runtimes` and `xcrun simctl list devicetypes`, for example:

```sh
make test-iphone IPHONE_TYPE=com.apple.CoreSimulator.SimDeviceType.iPhone-16
```

`IPAD_TYPE` and `IOS_RUNTIME` work the same way. An unsupported combination fails instead of silently switching targets.

For signing, device installation, archives, local IPA export and TestFlight, see [Distribution](DISTRIBUTION.md).
