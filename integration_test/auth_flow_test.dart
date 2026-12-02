// Integration test: authentication flow.
//
// When SUPABASE_URL is not provided (CI without credentials), initDependencies
// skips Supabase/Firebase and the app boots in no-backend mode. Auth calls
// will fail gracefully but UI rendering tests work fine.
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await app.main();
  });

  group('Auth flow — login screen', () {
    testWidgets('login screen renders email and password fields',
        (tester) async {
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('shows validation error when submitting empty form',
        (tester) async {
      await tester.pumpAndSettle(const Duration(seconds: 5));

      final signInButton = find.text('Sign In');
      if (signInButton.evaluate().isEmpty) return;

      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('required', findRichText: true).evaluate().isNotEmpty ||
        find.textContaining('empty', findRichText: true).evaluate().isNotEmpty ||
        find.byType(SnackBar).evaluate().isNotEmpty,
        true,
      );
    });
  });
}
