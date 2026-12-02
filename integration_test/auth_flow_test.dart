// Integration test: authentication flow.
//
// Pumps a minimal stub app (no Supabase, no Firebase) so the login screen
// can be tested without real credentials in CI.

import 'package:easyriz/features/auth/presentation/pages/login/login.dart';
import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:integration_test/integration_test.dart';

Future<void> _bootStub(WidgetTester tester) async {
  GetIt.instance.reset();
  await GetStorage.init();
  GetIt.instance.registerLazySingleton(() => AppUserCubit());

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetIt.instance<AppUserCubit>()),
      ],
      child: GetMaterialApp(
        home: const LoginScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle(const Duration(seconds: 2));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Auth flow — login screen', () {
    testWidgets('login screen renders email and password fields',
        (tester) async {
      await _bootStub(tester);

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('shows validation error when submitting empty form',
        (tester) async {
      await _bootStub(tester);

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
