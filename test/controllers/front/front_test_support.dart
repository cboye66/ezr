import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helpers/mock_local_storage.dart';

class MockProfilesController extends Mock implements ProfilesController {}

class MockSupabaseClientFront extends Mock implements SupabaseClient {}

late MockEasyRLocalStorage frontStorage;
late MockSupabaseClientFront frontSupabase;
late MockProfilesController frontProfiles;

/// Awaited reset + registration of the sl<> dependencies front controllers read.
Future<void> setUpFront() async {
  await GetIt.instance.reset();
  Get.reset();
  frontStorage = MockEasyRLocalStorage();
  frontSupabase = MockSupabaseClientFront();
  frontProfiles = MockProfilesController();
  when(() => frontProfiles.preferredCurrency).thenReturn(RxString('FCFA'));
  sl.registerSingleton<EasyRLocalStorage>(frontStorage);
  sl.registerSingleton<SupabaseClient>(frontSupabase);
  sl.registerSingleton<ProfilesController>(frontProfiles);
}

Future<void> tearDownFront() async {
  Get.reset();
  await GetIt.instance.reset();
}

/// Lets fire-and-forget async controller methods settle.
Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 20));

/// Registers a mocked repository (a GetxController) with GetX, stubbing the
/// lifecycle hooks GetX touches on registration.
T putMockRepo<T extends GetxController>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  return Get.put<T>(mock);
}

/// Pumps a GetMaterialApp so code paths using Get.context! (snackbars) work.
Future<void> pumpGetApp(WidgetTester tester) async {
  await tester.pumpWidget(const GetMaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: SizedBox()),
  ));
}

/// Drains snackbar timers so the test can finish cleanly.
Future<void> drainSnackbars(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 6));
  await tester.pump(const Duration(seconds: 1));
}
