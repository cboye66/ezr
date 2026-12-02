// Minimal GetIt + GetX bootstrap for unit/widget tests.
// Call setupTestDependencies() in setUp() and tearDownTestDependencies() in tearDown().
//
// Only the stubs required by CartController, FrontProductController and
// FavouritesController are registered here. Add more as new test files need them.

import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'mock_local_storage.dart';

class _MockSupabaseClient extends Mock implements SupabaseClient {}

late MockEasyRLocalStorage testStorage;

void setupTestDependencies() {
  // Reset both DI systems so tests are isolated.
  try { GetIt.instance.reset(); } catch (_) {}
  Get.reset();

  testStorage = MockEasyRLocalStorage();

  // Register stubs that controllers pull via sl<>().
  sl.registerSingleton<EasyRLocalStorage>(testStorage);
  sl.registerLazySingleton<SupabaseClient>(() => _MockSupabaseClient());

  // VariationController is accessed via sl() in CartController's field init.
  sl.registerLazySingleton<VariationController>(() => VariationController());
  Get.put<VariationController>(sl<VariationController>(), permanent: true);
}

void tearDownTestDependencies() {
  Get.reset();
  GetIt.instance.reset();
}
