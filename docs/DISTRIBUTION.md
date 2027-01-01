# Build and distribute IsaDraw

## Check the build

Install full Xcode 16.3+ on macOS. Open Xcode, select it under **Settings → Locations → Command Line Tools**, and install an iOS Simulator runtime. Use a test simulator: UI tests create drawings and change the app language. From the repository root, run:

```sh
make setup
make test
make release
```

`make release` is an unsigned compile check only, not an installable build or archive.

## Configure automatic signing

In Xcode Settings, sign in with your Apple Account. Open `IsaDraw.xcodeproj` and verify **IsaDraw → Signing & Capabilities → Automatically manage signing**.

Choose your account’s team by setting `DEVELOPMENT_TEAM` to its ID in the gitignored `Config/Signing.local.xcconfig`. If the default `com.isadraw.IsaDraw` is unavailable, set `PRODUCT_BUNDLE_IDENTIFIER` to a unique ID you control. Keep it stable across releases. Alternatively, pass overrides to each signing command. Replace placeholders including angle brackets:

```sh
make device TEAM_ID='<team-id>' BUNDLE_ID='<your-bundle-id>'
```

By default signing uses existing profiles. To authorize Xcode to contact Apple and update signing resources, add `PROVISIONING=1` to the relevant command (`-allowProvisioningUpdates`). For a new device, register it in Xcode first. Never commit credentials, private keys, provisioning profiles or local signing settings.

A free Personal Team limits app IDs and devices. Profiles expire after seven days; rebuild and reinstall to continue personal testing. TestFlight, App Store and ad hoc distribution require Apple Developer Program membership.

## Install on a paired iPhone or iPad

1. Connect and unlock an iPhone or iPad running iOS/iPadOS 17+. Trust the Mac when prompted. In **Window → Devices and Simulators**, confirm pairing and copy the device **Identifier** (UDID).
2. On the device, enable **Settings → Privacy & Security → Developer Mode**. Restart and confirm.
3. With local signing configured, build signed Debug and install it (physical devices only):

```sh
# make install builds the app too.
make install DEVICE_ID='<UDID>'
```

Tap the IsaDraw icon; installation does not launch it. If prompted, trust only your developer identity under **Settings → General → VPN & Device Management**. Deleting IsaDraw removes the local sketchbook.

## Archive and distribute

Check Apple’s current Xcode and SDK submission requirements. Increase the build number for each upload.

```sh
make archive BUILD_NUMBER=2
make export METHOD=app-store-connect
```

`make archive` creates a signed Release archive at `build/IsaDraw.xcarchive`. Optional `make export` uses that existing archive and writes locally to `build/export/<method>/`. Other methods: `release-testing` and `debugging`. **Export never uploads.** Move an existing archive or export out of the way before repeating the same command. `make clean` deletes `build/`, including archives.

Create a matching app record in App Store Connect. Double-click the archive to open Organizer. Choose **Validate App**, resolve issues, then **Distribute App → App Store Connect → Upload**. After processing, select the build in TestFlight, answer export compliance questions and invite internal testers. External testing may require Beta App Review.

## Before App Review

- Prepare metadata, iPhone and iPad screenshots, age rating, support and privacy policy URLs, and App Privacy answers. Make the policy accessible in-app.
- Verify disclosures and the privacy manifest against the build. IsaDraw saves locally; users can share drawings and PDFs through the system share sheet.
- Check artwork rights. Use sample sketches without children’s personal information. Review children’s privacy rules and Kids Category parental-gate requirements, especially for sharing. This is not legal advice.

Select the tested build in App Store Connect and submit it for review.
