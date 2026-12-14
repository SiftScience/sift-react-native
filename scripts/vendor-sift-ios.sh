#!/usr/bin/env bash
# Copies the Sift iOS SDK sources into ios/vendor/sift-ios.
#
# The pinned version lives in ios/vendor/sift-ios/VERSION (a sift-ios git tag)
# and, without the leading v, in the sift-ios dependency of Package.swift.
# To bump the SDK, run:  scripts/vendor-sift-ios.sh v2.2.9
# Without an argument the script re-vendors the tag already in VERSION.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/ios/vendor/sift-ios"
REPO="https://github.com/SiftScience/sift-ios.git"
TAG="${1:-$(cat "$DEST/VERSION")}"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$TAG" "$REPO" "$TMP/sift-ios"

# Releases up to 2.2.8 keep the privacy manifest at the repository root; later
# ones move it into Sift/ so SwiftPM bundles it with the Sift target.
MANIFEST="$TMP/sift-ios/Sift/PrivacyInfo.xcprivacy"
[ -f "$MANIFEST" ] || MANIFEST="$TMP/sift-ios/PrivacyInfo.xcprivacy"
[ -f "$MANIFEST" ] || { echo "No PrivacyInfo.xcprivacy in sift-ios $TAG" >&2; exit 1; }

# Swift Package Manager builds depend on the same sift-ios release. Bump it
# first so a failure here leaves the vendored copy untouched.
sed -i.bak -E "s#(sift-ios\.git\", exact: \")[^\"]+#\1${TAG#v}#" "$ROOT/Package.swift"
rm "$ROOT/Package.swift.bak"
grep -qF "sift-ios.git\", exact: \"${TAG#v}\"" "$ROOT/Package.swift" \
  || { echo "Could not set sift-ios ${TAG#v} in Package.swift" >&2; exit 1; }

rm -rf "$DEST/Sift"
mkdir -p "$DEST/Sift"
# Same source set as Sift.podspec: Sift/*.{h,m} and Sift/Vendor/*.{h,m}
cp "$TMP"/sift-ios/Sift/*.h "$TMP"/sift-ios/Sift/*.m "$DEST/Sift/"
if [ -d "$TMP/sift-ios/Sift/Vendor" ]; then
  mkdir -p "$DEST/Sift/Vendor"
  cp "$TMP"/sift-ios/Sift/Vendor/*.h "$TMP"/sift-ios/Sift/Vendor/*.m "$DEST/Sift/Vendor/"
fi
cp "$TMP/sift-ios/LICENSE" "$MANIFEST" "$DEST/"
echo "$TAG" > "$DEST/VERSION"

echo "Vendored sift-ios $TAG into ios/vendor/sift-ios"
