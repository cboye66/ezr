# EasyRiz

A Flutter-based e-commerce platform targeting Android, iOS, and Web.

---

## Local development setup

### Supabase credentials

Credentials are no longer hardcoded. Every `flutter run` / `flutter build` / `flutter test` command that connects to Supabase must receive three `--dart-define` flags:

| Flag | Where to find the value |
|---|---|
| `SUPABASE_URL` | Supabase dashboard → Project Settings → API → Project URL |
| `SUPABASE_ANON_KEY` | Same page → Project API keys → `anon` `public` |
| `SUPABASE_PUBLISHABLE_KEY` | Same page → Project API keys → publishable key |

**Option A — shell aliases (recommended)**

Add to `~/.zshrc` (or `~/.bashrc`), substituting real values:

```bash
export _SB_URL="https://your-project.supabase.co"
export _SB_ANON="eyJhb..."           # rotated anon key
export _SB_PK="your-publishable-key"

alias flutter-run='flutter run \
  --dart-define=SUPABASE_URL=$_SB_URL \
  --dart-define=SUPABASE_ANON_KEY=$_SB_ANON \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=$_SB_PK'

alias flutter-run-web='flutter run -d chrome \
  --dart-define=SUPABASE_URL=$_SB_URL \
  --dart-define=SUPABASE_ANON_KEY=$_SB_ANON \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=$_SB_PK'

alias flutter-build='flutter build appbundle --release \
  --dart-define=SUPABASE_URL=$_SB_URL \
  --dart-define=SUPABASE_ANON_KEY=$_SB_ANON \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=$_SB_PK'
```

Then `source ~/.zshrc` and use `flutter-run` / `flutter-run-web` / `flutter-build` instead of the bare flutter commands.

**Option B — VS Code launch.json**

Create or update `.vscode/launch.json` (keep this file out of git):

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "EasyRiz (mobile)",
      "request": "launch",
      "type": "dart",
      "args": [
        "--dart-define=SUPABASE_URL=https://your-project.supabase.co",
        "--dart-define=SUPABASE_ANON_KEY=eyJhb...",
        "--dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key"
      ]
    },
    {
      "name": "EasyRiz (Chrome)",
      "request": "launch",
      "type": "dart",
      "deviceId": "chrome",
      "args": [
        "--dart-define=SUPABASE_URL=https://your-project.supabase.co",
        "--dart-define=SUPABASE_ANON_KEY=eyJhb...",
        "--dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key"
      ]
    }
  ]
}
```

**Option C — Android Studio**

Open **Run → Edit Configurations → Additional run args** and paste:

```
--dart-define=SUPABASE_URL=https://your-project.supabase.co --dart-define=SUPABASE_ANON_KEY=eyJhb... --dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

> **Never commit credential values.** Add `.vscode/launch.json` and any local shell-script wrappers to `.gitignore`.

---

## Run locally

```bash
# Using the aliases defined above:
flutter-run              # default device
flutter-run-web          # Chrome

# Or inline, if you prefer not to use aliases:
flutter run \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhb... \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key

flutter run -d chrome    # web (same flags)
flutter run -d emulator  # Android emulator (list devices with `flutter devices`)
```

---

## Testing

### Run all unit and widget tests

```bash
flutter test test/ --reporter=expanded
```

### Run a single test file

```bash
flutter test test/widget/cart_controller_test.dart
```

### Run with coverage

```bash
flutter test test/ --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Run integration tests locally

Integration tests connect to Supabase, so the `--dart-define` flags are required here too.

**Web (headless Chrome — no emulator needed):**

```bash
chromedriver --port=4444 &
flutter test integration_test/integration_test.dart \
  -d web-server \
  --web-renderer html \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhb... \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

**Android emulator (emulator must be running first):**

```bash
flutter test integration_test/integration_test.dart \
  -d emulator-5554 \
  --dart-define=SUPABASE_URL=https://your-project.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJhb... \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

List available devices with `flutter devices`.

---

## Releasing

### Android

```bash
# Build only (uses version from pubspec.yaml):
KEYSTORE_PATH=~/easyriz-keystore.jks \
KEY_STORE_PASSWORD=<password> \
KEY_ALIAS=easyriz \
KEY_PASSWORD=<password> \
./scripts/release-android.sh

# Build and bump version:
KEYSTORE_PATH=~/easyriz-keystore.jks \
KEY_STORE_PASSWORD=<password> \
KEY_ALIAS=easyriz \
KEY_PASSWORD=<password> \
./scripts/release-android.sh 2.3.0+15 internal
```

The script builds `build/app/outputs/bundle/release/app-release.aab` and prints instructions for uploading to the Play Store.

### iOS

```bash
# Build only:
./scripts/release-ios.sh

# Build and bump version:
./scripts/release-ios.sh 2.3.0+15
```

Requires macOS + Xcode. Edit `ios/ExportOptions.plist` and replace `YOUR_TEAM_ID` with your Apple Developer Team ID before first use.

---

## GitHub Actions

### Trigger the test pipeline locally (act)

[`act`](https://github.com/nektos/act) runs GitHub Actions workflows on your machine using Docker.

```bash
# Install act (macOS):
brew install act

# Run the full test suite as it would run in CI:
act push --workflows .github/workflows/tests.yml

# Run only unit and widget tests:
act push --workflows .github/workflows/tests.yml --job unit-and-widget

# Run the web integration tests:
act push --workflows .github/workflows/tests.yml --job integration-web
```

Pass secrets the same way as CI:

```bash
act push \
  --workflows .github/workflows/tests.yml \
  --secret SUPABASE_URL=https://xxxx.supabase.co \
  --secret SUPABASE_ANON_KEY=eyJ... \
  --secret SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

Or put them in a file and pass `--secret-file .secrets` (do not commit this file).

### Trigger the deploy pipeline manually (GitHub UI or CLI)

**GitHub UI:**  
Go to **Actions → Deploy → Run workflow**, choose platform (`android`, `ios`, or `both`), track, and optionally a version string.

**GitHub CLI:**

```bash
# Deploy Android to internal track:
gh workflow run deploy.yml \
  -f platform=android \
  -f track=internal \
  -f version=2.3.0+15

# Deploy both platforms:
gh workflow run deploy.yml \
  -f platform=both \
  -f track=internal

# Watch the run:
gh run watch
```

### Required GitHub Secrets

Add these in **Settings → Secrets and Variables → Actions**:

| Secret | Used by | How to get it |
|---|---|---|
| `SUPABASE_URL` | tests, deploy | Supabase dashboard → Project Settings → API → Project URL |
| `SUPABASE_ANON_KEY` | tests, deploy | Same page → Project API keys → `anon` `public` |
| `SUPABASE_PUBLISHABLE_KEY` | tests, deploy | Same page → Project API keys → publishable key |
| `KEYSTORE_BASE64` | deploy (Android) | `base64 -i ~/easyriz-keystore.jks \| pbcopy` |
| `KEY_STORE_PASSWORD` | deploy (Android) | Your keystore password |
| `KEY_ALIAS` | deploy (Android) | `easyriz` |
| `KEY_PASSWORD` | deploy (Android) | Your key password |
| `PLAY_STORE_SERVICE_ACCOUNT_JSON` | deploy (Android) | Play Console → Setup → API access → Service account JSON |
| `IOS_DISTRIBUTION_CERT_BASE64` | deploy (iOS) | Export cert from Keychain Access as .p12, then `base64 -i cert.p12 \| pbcopy` |
| `IOS_CERTIFICATE_PASSWORD` | deploy (iOS) | Password you set when exporting .p12 |
| `IOS_KEYCHAIN_PASSWORD` | deploy (iOS) | Any strong password (used only during the CI run) |
| `IOS_PROVISIONING_PROFILE_BASE64` | deploy (iOS) | Download from Apple Developer portal, then `base64 -i profile.mobileprovision \| pbcopy` |
| `APP_STORE_CONNECT_API_KEY_ID` | deploy (iOS) | App Store Connect → Users → Integrations → Keys |
| `APP_STORE_CONNECT_API_ISSUER_ID` | deploy (iOS) | Same page as above |
| `APP_STORE_CONNECT_API_KEY_BASE64` | deploy (iOS) | Download the .p8 file, then `base64 -i AuthKey.p8 \| pbcopy` |

---

## Project links

- Privacy policy: https://www.privacypolicygenerator.info
- Android deployment guide: https://docs.flutter.dev/deployment/android
- Play Store console: https://play.google.com/console
- App Store Connect: https://appstoreconnect.apple.com
