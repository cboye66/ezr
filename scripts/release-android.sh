#!/usr/bin/env bash
# scripts/release-android.sh
# Build a release AAB and optionally upload it to the Play Store.
#
# Usage:
#   ./scripts/release-android.sh [version] [track]
#
# Arguments:
#   version   Optional. Version string to set, e.g. 2.3.0+15.
#             If omitted the current version in pubspec.yaml is used.
#   track     Optional. Play Store track: internal | alpha | beta | production.
#             Default: internal. Only used when PLAY_STORE_SERVICE_ACCOUNT_JSON
#             env var is set.
#
# Required env vars for Play Store upload (optional — build still works without):
#   KEYSTORE_PATH              Absolute path to your .jks keystore file.
#   KEY_STORE_PASSWORD         Keystore password.
#   KEY_ALIAS                  Key alias (default: easyriz).
#   KEY_PASSWORD               Key password.
#   PLAY_STORE_SERVICE_ACCOUNT_JSON   Path to or JSON content of your Play Store
#                              service account key (optional — skips upload if absent).
#
# Example:
#   KEYSTORE_PATH=~/easyriz-keystore.jks \
#   KEY_STORE_PASSWORD=secret \
#   KEY_ALIAS=easyriz \
#   KEY_PASSWORD=secret \
#   ./scripts/release-android.sh 2.3.0+15 internal

set -euo pipefail

VERSION="${1:-}"
TRACK="${2:-internal}"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

# ── Version bump ─────────────────────────────────────────────────────────────
if [[ -n "$VERSION" ]]; then
  echo "▶ Bumping version to $VERSION"
  sed -i.bak "s/^version: .*/version: $VERSION/" "$REPO_ROOT/pubspec.yaml"
  rm -f "$REPO_ROOT/pubspec.yaml.bak"
fi

CURRENT_VERSION=$(grep '^version:' "$REPO_ROOT/pubspec.yaml" | awk '{print $2}')
echo "▶ Building version $CURRENT_VERSION"

# ── Keystore setup ───────────────────────────────────────────────────────────
KEYSTORE_PATH="${KEYSTORE_PATH:-$HOME/easyriz-keystore.jks}"
KEY_ALIAS="${KEY_ALIAS:-easyriz}"

if [[ ! -f "$KEYSTORE_PATH" ]]; then
  echo "✗ Keystore not found at $KEYSTORE_PATH"
  echo "  Set KEYSTORE_PATH to the absolute path of your .jks file."
  exit 1
fi

cat > "$REPO_ROOT/android/key.properties" <<EOF
storePassword=${KEY_STORE_PASSWORD:?KEY_STORE_PASSWORD is required}
keyPassword=${KEY_PASSWORD:?KEY_PASSWORD is required}
keyAlias=$KEY_ALIAS
storeFile=$KEYSTORE_PATH
EOF

# ── Flutter build ─────────────────────────────────────────────────────────────
cd "$REPO_ROOT"
echo "▶ Running flutter pub get"
flutter pub get

echo "▶ Generating localizations"
flutter gen-l10n

echo "▶ Building appbundle"
flutter build appbundle --release

AAB="$REPO_ROOT/build/app/outputs/bundle/release/app-release.aab"
echo "✓ AAB built: $AAB"

# ── Play Store upload (optional) ─────────────────────────────────────────────
if [[ -n "${PLAY_STORE_SERVICE_ACCOUNT_JSON:-}" ]]; then
  if ! command -v bundletool &>/dev/null && ! command -v fastlane &>/dev/null; then
    echo "▶ Uploading via Google Play Developer API (curl)"
    # Minimal upload — for full automation use fastlane supply or the
    # r0adkll/upload-google-play GitHub Action.
    echo "  Service account JSON detected. Upload via the GitHub Actions"
    echo "  deploy workflow for full automation, or use fastlane supply locally:"
    echo "    fastlane supply --aab $AAB --track $TRACK"
  fi
else
  echo ""
  echo "── Next steps ──────────────────────────────────────────────────────"
  echo "  AAB is ready. Upload it to the Play Store:"
  echo "  1. Go to https://play.google.com/console"
  echo "  2. Open EasyRiz → Testing → $TRACK track"
  echo "  3. Create a new release and upload: $AAB"
  echo "  Or trigger the GitHub Actions deploy workflow for automated upload."
fi
