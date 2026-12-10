// Shared helpers for the controller tests in this directory.
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MockSupabaseClient extends Mock implements SupabaseClient {}

class MockGoTrueClient extends Mock implements GoTrueClient {}

class MockUser extends Mock implements User {}

late MockSupabaseClient supabase;
late MockGoTrueClient auth;

/// Resets both DI containers (awaiting GetIt) and registers a mocked Supabase client.
/// The signed-in user is `null` unless [signedInUser] is provided.
Future<void> setUpPersonalDeps({String? signedInUserId, String? email}) async {
  await GetIt.instance.reset();
  Get.reset();
  supabase = MockSupabaseClient();
  auth = MockGoTrueClient();
  when(() => supabase.auth).thenReturn(auth);
  if (signedInUserId == null) {
    when(() => auth.currentUser).thenReturn(null);
  } else {
    final user = MockUser();
    when(() => user.id).thenReturn(signedInUserId);
    when(() => user.email).thenReturn(email);
    when(() => auth.currentUser).thenReturn(user);
  }
  sl.registerSingleton<SupabaseClient>(supabase);
}

Future<void> tearDownPersonalDeps() async {
  Get.reset();
  await GetIt.instance.reset();
}

/// Registers [repo] so that `Get.put(RepoType())` inside a controller returns it.
T putRepo<T extends GetxController>(T repo) => Get.put<T>(repo, permanent: true);

/// Pumps a localized GetMaterialApp so `Get.context` (used by snackbars) is available.
Future<void> pumpLocalizedApp(WidgetTester tester) => tester.pumpWidget(GetMaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(),
    ));
