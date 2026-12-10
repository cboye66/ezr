import 'package:easyriz/data/repositories/profile/profile_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockProfilesRepo extends GetxController
    with Mock
    implements ProfilesRepository {}

void main() {
  late MockProfilesRepo repo;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final dir = Directory('.dart_tool/profile_controller_test_storage')
      ..createSync(recursive: true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => dir.absolute.path,
    );
    await GetStorage.init();
  });

  setUp(() async {
    repo = MockProfilesRepo();
  });

  group('signed in', () {
    late ProfilesController controller;

    setUp(() async {
      await setUpPersonalDeps(signedInUserId: 'u1', email: 'a@b.com');
      putRepo<ProfilesRepository>(repo);
      controller = ProfilesController();
    });

    tearDown(tearDownPersonalDeps);

    testWidgets('fetchProfileDetails populates fields and email',
        (tester) async {
      await pumpLocalizedApp(tester);
      await tester.runAsync(() async {
        when(() => repo.getProfiles()).thenAnswer((_) async => ProfilesModel(
              userId: 'u1',
              username: 'bob',
              statusMessage: 'hi',
              preferredCurrency: 'EUR',
              preferredLanguage: 'fr',
            ));

        final result = await controller.fetchProfileDetails();

        expect(result.username, 'bob');
        expect(controller.usernameController.text, 'bob');
        expect(controller.statusMessageController.text, 'hi');
        expect(controller.preferredCurrency.value, 'EUR');
        expect(controller.preferredLanguage.value, 'fr');
        expect(controller.profileEmail.value, 'a@b.com');
        expect(controller.loading.value, isFalse);
      });
    });

    test('clearProfile resets profile and email', () async {
      controller.profiles.value = ProfilesModel(userId: 'u1', username: 'bob');
      controller.profileEmail.value = 'a@b.com';

      controller.clearProfile();

      expect(controller.profiles.value.userId, '');
      expect(controller.profiles.value.username, isNull);
      expect(controller.profileEmail.value, '');
    });

    test(
        'updatePreferredCurrency (silent) persists remotely and updates the model',
        () async {
      when(() => repo.updateProfileSpecificValue(any()))
          .thenAnswer((_) async {});
      controller.profiles.value = ProfilesModel(userId: 'u1');

      await controller.updatePreferredCurrency('USD', silent: true);

      verify(() =>
              repo.updateProfileSpecificValue({'preferredCurrency': 'USD'}))
          .called(1);
      expect(controller.preferredCurrency.value, 'USD');
      expect(controller.profiles.value.preferredCurrency, 'USD');
    });

    testWidgets(
        'updatePreferredLanguage (silent) persists remotely and updates the model',
        (tester) async {
      await pumpLocalizedApp(tester);
      await tester.runAsync(() async {
        when(() => repo.updateProfileSpecificValue(any()))
            .thenAnswer((_) async {});
        controller.profiles.value = ProfilesModel(userId: 'u1');

        await controller.updatePreferredLanguage('fr', silent: true);

        verify(() =>
                repo.updateProfileSpecificValue({'preferredLanguage': 'fr'}))
            .called(1);
        expect(controller.preferredLanguage.value, 'fr');
        expect(controller.profiles.value.preferredLanguage, 'fr');
      });
    });
  });

  group('anonymous', () {
    late ProfilesController controller;

    setUp(() async {
      await setUpPersonalDeps();
      putRepo<ProfilesRepository>(repo);
      controller = ProfilesController();
    });

    tearDown(tearDownPersonalDeps);

    testWidgets(
        'fetchProfileDetails never hits the repository and returns an empty profile',
        (tester) async {
      await pumpLocalizedApp(tester);
      await tester.runAsync(() async {
        final result = await controller.fetchProfileDetails();

        expect(result.userId, '');
        expect(controller.preferredCurrency.value, isNotEmpty);
        expect(controller.loading.value, isFalse);
        verifyNever(() => repo.getProfiles());
      });
    });

    test('updatePreferredCurrency (silent) only changes local state', () async {
      await controller.updatePreferredCurrency('USD', silent: true);

      expect(controller.preferredCurrency.value, 'USD');
      verifyNever(() => repo.updateProfileSpecificValue(any()));
    });

    test('starts with the default currency', () {
      expect(
          controller.preferredCurrency.value, EasyRCurrencies.defaultCurrency);
    });
  });
}
