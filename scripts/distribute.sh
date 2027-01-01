#!/bin/bash
# Physical builds use Xcode's configured Apple account, never credentials from this repo.
set -euo pipefail
fail() { echo "$*" >&2; exit 2; }
archive=build/IsaDraw.xcarchive
# Provisioning updates may change resources in the developer account. Opt in explicitly.
provisioning=
case ${PROVISIONING:-0} in
    1) provisioning=-allowProvisioningUpdates ;;
    0) ;;
    *) fail 'Use PROVISIONING=1 to permit automatic provisioning updates.' ;;
esac
if [[ $1 == export ]]; then
    case ${METHOD:-} in
        debugging|release-testing|app-store-connect) ;;
        *) fail 'Specify METHOD=debugging, release-testing or app-store-connect.' ;;
    esac
    [[ -d $archive ]] || fail 'Run make archive first.'
    out="build/export/$METHOD"
    [[ ! -e $out ]] || fail "Move $out aside before exporting again."
    plist=build/ExportOptions.plist
    plutil -create xml1 "$plist"
    plutil -insert method -string "$METHOD" "$plist"
    plutil -insert signingStyle -string automatic "$plist"
    plutil -insert destination -string export "$plist"
    plutil -insert manageAppVersionAndBuildNumber -bool NO "$plist"
    xcodebuild -exportArchive -archivePath "$archive" -exportPath "$out" \
        -exportOptionsPlist "$plist" ${provisioning:+"$provisioning"}
    exit
fi

args=(-quiet -project IsaDraw.xcodeproj -scheme IsaDraw -derivedDataPath build/device ${provisioning:+"$provisioning"})
if [[ -n ${TEAM_ID:-} ]]; then
    [[ $TEAM_ID =~ ^[A-Z0-9]{10}$ ]] || fail 'TEAM_ID must be a ten-character Apple team ID.'
    args+=("DEVELOPMENT_TEAM=$TEAM_ID")
fi
if [[ -n ${BUNDLE_ID:-} ]]; then
    [[ $BUNDLE_ID =~ ^[a-zA-Z0-9-]+(\.[a-zA-Z0-9-]+)+$ ]] || fail 'Set a reverse-DNS BUNDLE_ID.'
    args+=("PRODUCT_BUNDLE_IDENTIFIER=$BUNDLE_ID")
fi
if [[ -n ${BUILD_NUMBER:-} ]]; then
    [[ $BUILD_NUMBER =~ ^[1-9][0-9]*$ ]] || fail 'Use a positive integer BUILD_NUMBER.'
    args+=("CURRENT_PROJECT_VERSION=$BUILD_NUMBER")
fi
case $1 in
    archive)
        [[ ! -e $archive ]] || fail "Move $archive aside before archiving again."
        xcodebuild "${args[@]}" -configuration Release -destination 'generic/platform=iOS' \
            -archivePath "$archive" archive
        echo "Created $archive"
        ;;
    device|install)
        destination='generic/platform=iOS'
        if [[ $1 == install ]]; then
            [[ ${DEVICE_ID:-} =~ ^[A-Fa-f0-9]{8}-[A-Fa-f0-9]{16}$ || ${DEVICE_ID:-} =~ ^[A-Fa-f0-9]{40}$ ]] || \
                fail 'Set DEVICE_ID to the paired physical device UDID from Xcode.'
            destination="platform=iOS,id=$DEVICE_ID"
        fi
        xcodebuild "${args[@]}" -configuration Debug -destination "$destination" build
        app=build/device/Build/Products/Debug-iphoneos/IsaDraw.app
        codesign --verify --strict "$app"
        echo "Signed $app"
        if [[ $1 == install ]]; then
            xcrun devicectl device install app --device "$DEVICE_ID" "$app"
        fi
        ;;
    *) fail 'Expected device, install, archive or export.' ;;
esac
