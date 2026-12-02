#!/usr/bin/env bash
# scripts/release-ios.sh
# Build a release IPA and open it in Xcode Organizer for distribution.
#
# Usage:
#   ./scripts/release-ios.sh [version]
#
# Arguments:
#   version   Optional. Version string to set, e.g. 2.3.0+15.
#             If omitted the current version in pubspec.yaml is used.
#             The script syncs the version into Xcode's CFBundleShortVersionString
#             and CFBundleVersion automatically.
#
# Prerequisites:
#   - macOS with Xcode installed and Command Line Tools active.
#   - A valid Apple Distribution certificate and provisioning profile installed
#     in Xcode (or via Xcode → Preferences → Accounts → Manage Certificates).
#   - ios/ExportOptions.plist configured for your team (see below).
#
# ExportOptions.plist (ios/ExportOptions.plist) minimal template:
#   <?xml version="1.0" encoding="UTF-8"?>
#   <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
#     "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
#   <plist version="1.0"><dict>
#     <key>method</key><string>app-store</string>
#     <key>teamID</key><string>YOUR_TEAM_ID</string>
#     <key>uploadBitcode</key><false/>
#     <key>uploadSymbols</key><true/>
#   </dict></plist>
#
# Example:
#   ./scripts/release-ios.sh 2.3.0+15

set -euo pipefail

VERSION="${1:-}"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

if [[ "$(uname)" != "Darwin" ]]; then
  echo "✗ iOS builds require macOS."
  exit 1
fi

# ── Version bump ─────────────────────────────────────────────────────────────
if [[ -n "$VERSION" ]]; then
  echo "▶ Bumping version to $VERSION"
  sed -i.bak "s/^version: .*/version: $VERSION/" "$REPO_ROOT/pubspec.yaml"
  rm -f "$REPO_ROOT/pubspec.yaml.bak"

  # Sync into Xcode project — flutter build ipa does this automatically,
  # but doing it here keeps things explicit.
  FLUTTER_VERSION="${VERSION%%+*}"   # e.g. 2.3.0
  BUILD_NUMBER="${VERSION##*+}"      # e.g. 15
  /usr/libexec/PlistBuddy -c \
    "Set :CFBundleShortVersionString $FLUTTER_VERSION" \
    "$REPO_ROOT/ios/Runner/Info.plist"
  /usr/libexec/PlistBuddy -c \
    "Set :CFBundleVersion $BUILD_NUMBER" \
    "$REPO_ROOT/ios/Runner/Info.plist"
fi

CURRENT_VERSION=$(grep '^version:' "$REPO_ROOT/pubspec.yaml" | awk '{print $2}')
echo "▶ Building version $CURRENT_VERSION"

# ── Flutter build ─────────────────────────────────────────────────────────────
cd "$REPO_ROOT"
echo "▶ Running flutter pub get"
flutter pub get

echo "▶ Generating localizations"
flutter gen-l10n

EXPORT_PLIST="$REPO_ROOT/ios/ExportOptions.plist"
if [[ ! -f "$EXPORT_PLIST" ]]; then
  echo "✗ ios/ExportOptions.plist not found."
  echo "  Create it with your Apple Team ID — see the script header for a template."
  exit 1
fi

echo "▶ Building IPA"
flutter build ipa --release --export-options-plist="$EXPORT_PLIST"

IPA_PATH=$(find "$REPO_ROOT/build/ios/ipa" -name "*.ipa" | head -1)
echo "✓ IPA built: $IPA_PATH"

# ── Upload to TestFlight (optional via altool / xcrun) ───────────────────────
echo ""
echo "── Next steps ──────────────────────────────────────────────────────"
echo "  Option A — Xcode Organizer (manual):"
echo "    open \"$REPO_ROOT/build/ios/archive/Runner.xcarchive\""
echo "    Then: Distribute App → App Store Connect → Upload"
echo ""
echo "  Option B — altool (command line, requires App Store Connect API key):"
echo "    xcrun altool --upload-app \\"
echo "      --type ios \\"
echo "      --file \"$IPA_PATH\" \\"
echo "      --apiKey YOUR_KEY_ID \\"
echo "      --apiIssuer YOUR_ISSUER_ID \\"
echo "      --apiKeyPath /path/to/AuthKey_KEYID.p8"
echo ""
echo "  Option C — trigger the GitHub Actions deploy workflow."
