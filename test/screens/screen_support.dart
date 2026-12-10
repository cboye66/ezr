import 'dart:async';
import 'dart:io';

import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/local_storage/storage_utility.dart';
import 'package:easyriz/utils/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart' as mui
    show GlobalMaterialLocalizations;
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthState;

import '../helpers/mock_local_storage.dart';

class MockSupabaseClientScreens extends Mock implements SupabaseClient {}

class MockAuthBloc extends Mock implements AuthBloc {}

class MockProfilesControllerScreens extends Mock
    implements ProfilesController {}

late MockEasyRLocalStorage screenStorage;
late MockProfilesControllerScreens screenProfiles;

/// Initialises GetStorage on a throwaway directory. Call from setUpAll.
Future<Directory> initScreenStorage() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final tmp = Directory.systemTemp.createTempSync('screens');
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (call) async => tmp.path,
  );
  await GetStorage.init();
  return tmp;
}

/// Resets both DI systems and registers the sl<> dependencies screens read.
Future<void> setUpScreens() async {
  await GetIt.instance.reset();
  Get.reset();
  screenStorage = MockEasyRLocalStorage();
  screenProfiles = MockProfilesControllerScreens();
  when(() => screenProfiles.preferredCurrency).thenReturn(RxString('FCFA'));
  sl.registerSingleton<EasyRLocalStorage>(screenStorage);
  sl.registerSingleton<SupabaseClient>(MockSupabaseClientScreens());
  sl.registerSingleton<ProfilesController>(screenProfiles);
  putMock<ProfilesController, MockProfilesControllerScreens>(screenProfiles);
}

/// Registers a mocked GetxController, stubbing the lifecycle hooks GetX reads.
M putMock<T extends GetxController, M extends T>(M mock) {
  when(() => mock.onStart)
      .thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete)
      .thenReturn(InternalFinalCallback<void>(callback: () {}));
  Get.put<T>(mock);
  return mock;
}

Future<void> tearDownScreens() async {
  Get.reset();
  await GetIt.instance.reset();
}

const mobileSize = Size(400, 900);
const desktopSize = Size(1400, 900);

/// Pumps a full [screen] inside a themed, localized GetMaterialApp.
Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  Size size = mobileSize,
  Widget Function(Widget child)? wrap,
  bool settle = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  // The test font (Ahem) is much wider than the real one, so layout overflows
  // are test artefacts, not defects.
  final originalOnError = FlutterError.onError;
  FlutterError.onError = (details) {
    if (details.exceptionAsString().contains('overflowed')) return;
    originalOnError?.call(details);
  };
  addTearDown(() => FlutterError.onError = originalOnError);
  await tester.pumpWidget(GetMaterialApp(
    theme: EasyRAppTheme.lightTheme,
    darkTheme: EasyRAppTheme.darkTheme,
    themeMode: ThemeMode.light,
    locale: const Locale('en'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      // data_table_2 and pinput resolve material_ui's MaterialLocalizations
      mui.GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: wrap != null ? wrap(screen) : screen,
  ));
  await tester.pump();
  if (settle) await tester.pump(const Duration(milliseconds: 100));
}

/// A stubbed AuthBloc whose emitted states can be pushed through [states].
MockAuthBloc newMockAuthBloc({AuthState? initial}) {
  registerFallbackValue(AuthCurrentUser());
  final bloc = MockAuthBloc();
  final states = StreamController<AuthState>.broadcast();
  addTearDown(states.close);
  when(() => bloc.state).thenReturn(initial ?? AuthInitial());
  when(() => bloc.stream).thenAnswer((_) => states.stream);
  when(() => bloc.close()).thenAnswer((_) async {});
  when(() => bloc.add(any())).thenReturn(null);
  return bloc;
}
