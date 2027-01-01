# macOS ships GNU Make 3.81. Prefer an explicit Xcode over changing xcode-select globally.
ifeq ($(strip $(DEVELOPER_DIR)),)
DEVELOPER_DIR := $(shell xcode-select -p 2>/dev/null)
ifeq ($(wildcard $(DEVELOPER_DIR)/usr/bin/xcodebuild),)
DEVELOPER_DIR := /Applications/Xcode.app/Contents/Developer
endif
endif
export DEVELOPER_DIR
export TEAM_ID BUNDLE_ID DEVICE_ID BUILD_NUMBER METHOD PROVISIONING
export IPHONE_TYPE IPAD_TYPE IOS_RUNTIME

XCODE = xcodebuild -quiet -project IsaDraw.xcodeproj -scheme IsaDraw

.PHONY: help setup runtime build release test test-iphone test-ipad screenshots device install archive export clean
help:
	@echo 'make setup        Verify full Xcode and create local configuration'
	@echo 'make runtime      Download iOS platform support if missing (large download)'
	@echo 'make build        Debug simulator build, no account needed'
	@echo 'make release      Unsigned Release compile for iOS, not for installation'
	@echo 'make test         Run unit and UI tests on isolated iPhone and iPad simulators'
	@echo 'make test-iphone  Test one family (also: test-ipad)'
	@echo 'make screenshots  Run both suites and refresh docs/screenshots/'
	@echo 'make device       Signed Debug app; see docs/DISTRIBUTION.md'
	@echo 'make install      Build and install on DEVICE_ID=<physical UDID>'
	@echo 'make archive      Signed Release archive (optional BUILD_NUMBER=...)'
	@echo 'make export       Export existing archive locally; specify METHOD=...'
	@echo 'make clean        Remove generated build/ including archives and exports'

setup:
	@scripts/setup.sh

runtime:
	xcodebuild -downloadPlatform iOS

build: setup
	$(XCODE) -configuration Debug -destination 'generic/platform=iOS Simulator' -derivedDataPath build/simulator build

release: setup
	$(XCODE) -configuration Release -destination 'generic/platform=iOS' -derivedDataPath build/release CODE_SIGNING_ALLOWED=NO build

test: test-iphone test-ipad

test-iphone test-ipad: setup
	@/usr/bin/python3 scripts/simulator.py $(@:test-%=%)

screenshots: test
	@/usr/bin/python3 scripts/screenshots.py

device install archive export: setup
	@scripts/distribute.sh $@

clean:
	rm -rf -- build
