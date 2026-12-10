import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockSettingsRepo extends GetxController with Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepo repo;
  late SettingsController controller;

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<SettingsRepository>(MockSettingsRepo()) as MockSettingsRepo;
    controller = SettingsController();
  });

  tearDown(tearDownPersonalDeps);

  test('defaults to the default currency and an active shop', () {
    expect(controller.selectedCurrency.value, EasyRCurrencies.defaultCurrency);
    expect(controller.shopIsActive.value, isTrue);
  });

  test('fetchSettingDetails fills form controllers and observables', () async {
    when(() => repo.getSettings()).thenAnswer((_) async => SettingsModel(
          userId: 'u1',
          businessName: 'Shop',
          deliveryLocations: 'Douala',
          taxRate: 2.5,
          shippingCost: 1000,
          freeShippingThreshold: 20000,
          currency: 'EUR',
          isActive: false,
        ));

    await controller.fetchSettingDetails();

    expect(controller.businessNameController.text, 'Shop');
    expect(controller.deliveryLocationsController.text, 'Douala');
    expect(controller.taxController.text, '2.5');
    expect(controller.shippingController.text, '1000.0');
    expect(controller.freeShippingThresholdController.text, '20000.0');
    expect(controller.selectedCurrency.value, 'EUR');
    expect(controller.shopIsActive.value, isFalse);
    expect(controller.loading.value, isFalse);
  });

  test('missing free-shipping threshold leaves the field empty', () async {
    when(() => repo.getSettings()).thenAnswer((_) async => SettingsModel(userId: 'u1'));
    await controller.fetchSettingDetails();
    expect(controller.freeShippingThresholdController.text, '');
  });

  test('clearSettings resets to an empty model', () async {
    controller.settings.value = SettingsModel(userId: 'u1', businessName: 'Shop');
    controller.clearSettings();
    expect(controller.settings.value.userId, '');
    expect(controller.settings.value.businessName, '');
  });

  testWidgets('fetchSettingDetails failure returns an empty model and resets loading', (tester) async {
    await pumpLocalizedApp(tester);
    when(() => repo.getSettings()).thenThrow(Exception('down'));

    final result = await controller.fetchSettingDetails();
    await tester.pump(const Duration(seconds: 5));

    expect(result.userId, '');
    expect(controller.loading.value, isFalse);
  });

  testWidgets('toggleShopActive persists and updates state', (tester) async {
    await pumpLocalizedApp(tester);
    when(() => repo.setShopActive('u1', false)).thenAnswer((_) async {});

    await controller.toggleShopActive('u1', false);
    await tester.pump(const Duration(seconds: 5));

    verify(() => repo.setShopActive('u1', false)).called(1);
    expect(controller.shopIsActive.value, isFalse);
    expect(controller.settings.value.isActive, isFalse);
  });

  testWidgets('toggleShopActive leaves state untouched when the repository fails', (tester) async {
    await pumpLocalizedApp(tester);
    when(() => repo.setShopActive(any(), any())).thenThrow(Exception('rls'));

    await controller.toggleShopActive('u1', false);
    await tester.pump(const Duration(seconds: 5));

    expect(controller.shopIsActive.value, isTrue);
  });
}
