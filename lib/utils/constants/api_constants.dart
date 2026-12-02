// Credentials are injected at build time via --dart-define.
// Never hardcode values here — see AGENTS.md for the build flag approach.
// Example: flutter build appbundle \
//   --dart-define=SUPABASE_URL=https://your-project.supabase.co \
//   --dart-define=SUPABASE_ANON_KEY=eyJ... \
//   --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_...
class AppSecrets {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnon = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const supabasePublishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
}
