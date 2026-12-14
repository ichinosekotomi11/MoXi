#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -r "$out"' EXIT
xcodebuild -project MoXi.xcodeproj -scheme MoXi -configuration Release -destination 'generic/platform=iOS' -derivedDataPath "$out/build" CODE_SIGNING_ALLOWED=NO DEBUG_INFORMATION_FORMAT=dwarf GCC_GENERATE_DEBUGGING_SYMBOLS=NO STRIP_INSTALLED_PRODUCT=YES build
mkdir -p "$out/Payload" dist
ditto --norsrc --noextattr "$out/build/Build/Products/Release-iphoneos/MoXi.app" "$out/Payload/MoXi.app"
version=$(plutil -extract CFBundleShortVersionString raw Info.plist)
file="MoXi-$version-unsigned.ipa"
(cd "$out"; zip -qr "$file" Payload)
mv "$out/$file" dist/
(cd dist; shasum -a 256 "$file" > "$file.sha256")
