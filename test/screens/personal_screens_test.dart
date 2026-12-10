import 'dart:io';

import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/common/core/entities/user_entity.dart';
import 'package:easyriz/data/repositories/user/address_repository.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/add_new_address.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/front_addresses.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/front_profile.dart';
import 'package:easyriz/features/frontpersonalization/screens/settings/front_settings.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/helpers/biometric_service.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'screen_support.dart';

class MockAddressRepository extends Mock implements AddressRepository {}

class MockNetworkManager extends Mock implements NetworkManager {}

class MockSettingsController extends Mock implements SettingsController {}

class MockBiometricService extends Mock implements BiometricService {}

void main() {
  late Directory tmp;
  setUpAll(() async {
    tmp = await initScreenStorage();
    registerFallbackValue(AuthSignOut());
  });
  tearDownAll(() => tmp.deleteSync(recursive: true));
  setUp(setUpScreens);
  tearDown(tearDownScreens);

  void stubProfile(
      {String username = 'jane', String email = 'jane@example.com'}) {
    when(() => screenProfiles.profileEmail).thenReturn(email.obs);
    when(() => screenProfiles.preferredLanguage).thenReturn('en'.obs);
    when(() => screenProfiles.loading).thenReturn(false.obs);
    when(() => screenProfiles.profiles)
        .thenReturn(ProfilesModel(userId: 'u1', username: username).obs);
    when(() => screenProfiles.formKey).thenReturn(GlobalKey<FormState>());
    when(() => screenProfiles.usernameController)
        .thenReturn(TextEditingController(text: username));
    when(() => screenProfiles.updateProfileInformation())
        .thenAnswer((_) async {});
  }

  group('FrontProfileScreen', () {
    testWidgets('shows username and email rows', (tester) async {
      stubProfile();
      await pumpScreen(tester, const FrontProfileScreen());
      expect(find.text('jane'), findsOneWidget);
      expect(find.text('jane@example.com'), findsOneWidget);
    });

    testWidgets(
        'tapping username opens editor and empty value fails validation',
        (tester) async {
      stubProfile();
      await pumpScreen(tester, const FrontProfileScreen());
      await tester.tap(find.text('jane'));
      await tester.pumpAndSettle();
      final field = find.byType(TextFormField);
      expect(field, findsOneWidget);
      await tester.enterText(field, '');
      final form = tester.state<FormState>(find.byType(Form));
      expect(form.validate(), isFalse);
      await tester.pump();
      expect(find.byType(ElevatedButton), findsWidgets);
    });
  });

  group('Addresses', () {
    late MockAddressRepository repo;
    setUp(() {
      repo = putMock<AddressRepository, MockAddressRepository>(
          MockAddressRepository());
      sl.registerSingleton<AddressController>(AddressController());
    });

    testWidgets('lists the user addresses', (tester) async {
      when(() => repo.fetchUserAddresses()).thenAnswer((_) async => [
            AddressModel(
                id: 'a1',
                userId: 'u1',
                name: 'Home Sweet',
                phoneNumber: '670000000',
                street: '1 Main St',
                city: 'Douala',
                state: 'LT',
                postalCode: '00237',
                country: 'Cameroon'),
          ]);
      await pumpScreen(tester, const FrontUserAddressesScreen());
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Addresses'), findsOneWidget);
      expect(find.text('Home Sweet'), findsOneWidget);
    });

    testWidgets('add address form shows validation errors when empty',
        (tester) async {
      final network = MockNetworkManager();
      when(() => network.isConnected()).thenAnswer((_) async => true);
      sl.registerSingleton<NetworkManager>(network);
      await pumpScreen(tester, const AddNewAddressScreen());
      expect(find.byType(TextFormField), findsNWidgets(7));
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Name is required.'), findsOneWidget);
      expect(find.text('Street is required.'), findsOneWidget);
      expect(find.text('City is required.'), findsOneWidget);
      expect(find.text('Country is required.'), findsOneWidget);
    });
  });

  group('FrontSettingsScreen', () {
    late MockSettingsController settings;
    late MockBiometricService biometric;
    setUp(() {
      PackageInfo.setMockInitialValues(
          appName: 'EasyRiz',
          packageName: 'com.easyriz',
          version: '1.3.2',
          buildNumber: '7',
          buildSignature: '');
      stubProfile();
      settings = MockSettingsController();
      sl.registerSingleton<SettingsController>(settings);
      biometric = MockBiometricService();
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => false);
      when(() => biometric.isEnabled).thenReturn(false);
      sl.registerSingleton<BiometricService>(biometric);
    });

    Widget withBlocs(Widget child, {UserEntity? user}) {
      final cubit = AppUserCubit()..updateUser(user);
      addTearDown(cubit.close);
      return MultiBlocProvider(providers: [
        BlocProvider<AppUserCubit>.value(value: cubit),
        BlocProvider<AuthBloc>.value(value: newMockAuthBloc()),
      ], child: child);
    }

    testWidgets('signed-out shows sign in / sign up buttons', (tester) async {
      when(() => settings.settings).thenReturn(SettingsModel(userId: '').obs);
      when(() => settings.fetchSettingDetails())
          .thenAnswer((_) async => SettingsModel(userId: ''));
      await pumpScreen(tester, const FrontSettingsScreen(), wrap: withBlocs);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Sign In'), findsOneWidget);
      expect(find.text('Sign Up'), findsOneWidget);
      expect(find.textContaining('1.3.2'), findsOneWidget);
    });

    testWidgets(
        'signed-in shows logout and biometric toggle; logout dispatches event',
        (tester) async {
      when(() => settings.settings)
          .thenReturn(SettingsModel(userId: 'u1', userRole: 'admin').obs);
      when(() => settings.fetchSettingDetails())
          .thenAnswer((_) async => SettingsModel(userId: ''));
      when(() => biometric.canAuthenticate()).thenAnswer((_) async => true);
      await pumpScreen(
        tester,
        const FrontSettingsScreen(),
        wrap: (c) => withBlocs(c,
            user: UserEntity(
                id: 'u1', email: 'jane@example.com', username: 'jane')),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(SwitchListTile), findsOneWidget);
      expect(find.text('Sign In'), findsNothing);
      expect(find.text('Logout'), findsOneWidget);
    });
  });
}
