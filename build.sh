#!/bin/bash
# Builds an unsigned PipDesk.ipa. Runs on a GitHub macOS runner.
set -euo pipefail
cd "$(dirname "$0")"
APP=Payload/PipDesk.app
mkdir -p "$APP"
xcrun --sdk iphoneos swiftc -O -target arm64-apple-ios15.0 -sdk "$(xcrun --sdk iphoneos --show-sdk-path)" main.swift -o "$APP/PipDesk"
cp Info.plist AppIcon*.png "$APP/"
cp -R www "$APP/"
codesign --force --sign - "$APP"
zip -qry PipDesk.ipa Payload
