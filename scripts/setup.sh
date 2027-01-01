#!/bin/bash
# Called from the project root by make with DEVELOPER_DIR set for this build only.
set -euo pipefail
if [[ $(uname -s) != Darwin ]] || ! xcrun --find xcodebuild >/dev/null 2>&1; then
    echo 'Install full Xcode 16.3+ on macOS, then run make setup (see docs/BUILDING.md).' >&2
    exit 1
fi
if ! xcodebuild -checkFirstLaunchStatus; then
    echo 'Open Xcode, accept the license and complete first-launch setup before retrying.' >&2
    exit 1
fi
version=$(xcodebuild -version | awk '/^Xcode / {print $2}')
if ! /usr/bin/python3 -c 'import sys; sys.exit(tuple(map(int, sys.argv[1].split(".")[:2])) < (16,3))' "$version"; then
    echo 'Xcode 16.3+ and its Python 3 tools are required.' >&2
    exit 1
fi
xcrun --find simctl >/dev/null
xcrun --find xcresulttool >/dev/null
xcrun --sdk iphoneos --show-sdk-version >/dev/null
mkdir -p build
if [[ ! -e Config/Signing.local.xcconfig ]]; then
    (set -C; cat >Config/Signing.local.xcconfig <<'CONFIG'
// Optional, for physical devices and archives only. Keep this file local.
// DEVELOPMENT_TEAM = YOURTEAMID
// PRODUCT_BUNDLE_IDENTIFIER = com.example.IsaDraw
CONFIG
    )
fi
echo "Xcode $version — local build environment ready."
