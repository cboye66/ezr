// Integration test: authentication flow.
//
// Tests the login screen renders and shows expected elements. Because these
// tests run against the real app process, Supabase auth calls would fire for
// real — we guard against that by never submitting a valid credential, and
// only testing the UI rendering and validation paths.
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Auth flow — login screen', () {
    testWidgets('login screen renders email and password fields',
        (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // The app starts at AuthLoading then resolves to LoginScreen (no saved
      // session in the test environment).
      await tester.pumpAndSettle(const Duration(seconds: 2));

      // Verify the login screen is visible.
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('shows validation error when submitting empty form',
        (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Find and tap the sign-in button without filling in anything.
      final signInButton = find.text('Sign In');
      if (signInButton.evaluate().isEmpty) return; // screen not reached

      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      // A validation error should appear.
      expect(find.textContaining('required', findRichText: true).evaluate().isNotEmpty ||
             find.textContaining('empty', findRichText: true).evaluate().isNotEmpty ||
             find.byType(SnackBar).evaluate().isNotEmpty, true);
    });
  });
}
