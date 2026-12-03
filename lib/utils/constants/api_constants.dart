// Credentials are injected at build time via --dart-define.
// Never hardcode secrets here — see AGENTS.md for the build flag approach.
// Example: flutter build appbundle \
//   --dart-define=SUPABASE_URL=https://your-project.supabase.co \
//   --dart-define=SUPABASE_ANON_KEY=eyJ... \
//   --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_...
//
// GOOGLE_SERVER_CLIENT_ID is the OAuth 2.0 web client ID (type=3) from
// google-services.json. It is not a secret — it is already in the committed
// JSON file — but we centralise it here so it is easy to rotate.
class AppSecrets {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnon = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const supabasePublishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  static const googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue: '433940626610-j1n2q0kn4v9pm92rlq9hgdh9q7cbcikn.apps.googleusercontent.com',
  );
}
