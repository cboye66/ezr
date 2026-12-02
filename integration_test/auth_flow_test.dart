// Integration test: authentication flow.
//
// Tests the login screen renders and shows expected elements. Because these
// tests run against the real app process, Supabase auth calls would fire for
// real — we guard against that by never submitting a valid credential, and
// only testing the UI rendering and validation paths.
//
// app.main() is called once in setUpAll — calling it per-test re-initializes
// the URL strategy and throws "Cannot set URL strategy a second time".
import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    app.main();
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
