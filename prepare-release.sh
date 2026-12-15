#!/bin/bash
# Run on the maintainer Mac with the original MenuStats signing key in Keychain.
set -euo pipefail
cd "$(dirname "$0")"
version=$(cat VERSION)
sdk=$(./sparkle.sh)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git archive HEAD | tar -x -C "$tmp"
swiftc "$tmp/Sources/IdleRestart.swift" "$tmp/tests/idle.swift" -o "$tmp/check-idle"
"$tmp/check-idle"
[[ $(cat "$tmp/VERSION") == "$version" ]]
(cd "$tmp"; ./build.sh --universal)
mkdir "$tmp/feed"
cp "$tmp/MenuStats.zip" "$tmp/feed/"
"$sdk/bin/generate_appcast" --account app.menustats --maximum-deltas 0 \
  --download-url-prefix "https://github.com/mdrzn/menustats/releases/download/v$version/" "$tmp/feed"
swift tests/verify-update.swift "$tmp/feed" "$tmp/MenuStats.app"
out="dist/v$version"
mkdir -p "$out"
cp "$tmp/feed/"{MenuStats.zip,appcast.xml} "$out/"
echo "Ready for GitHub Releases: $out"
