import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SettingsModel toMap / fromSnapshot round-trip', () {
    final settings = SettingsModel(
      id: 's1',
      userId: 'u1',
      userRole: 'admin',
      taxRate: 5.5,
      shippingCost: 1500.0,
      freeShippingThreshold: 10000.0,
      businessName: 'SportShop',
      deliveryLocations: 'Douala, Yaounde',
      businessLogo: 'https://example.com/logo.png',
      currency: 'FCFA',
    );

    test('toMap does not include id', () {
      final map = settings.toMap();
      expect(map.containsKey('id'), isFalse);
    });

    test('toMapWithId includes id', () {
      expect(settings.toMapWithId()['id'], 's1');
    });

    test('restores all fields via fromSnapshot', () {
      final map = settings.toMapWithId();
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.userId, 'u1');
      expect(restored.userRole, 'admin');
      expect(restored.taxRate, 5.5);
      expect(restored.shippingCost, 1500.0);
      expect(restored.freeShippingThreshold, 10000.0);
      expect(restored.businessName, 'SportShop');
      expect(restored.deliveryLocations, 'Douala, Yaounde');
      expect(restored.businessLogo, 'https://example.com/logo.png');
      expect(restored.currency, 'FCFA');
    });

    test('defaults currency to FCFA when absent', () {
      final map = settings.toMapWithId()..remove('currency');
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.currency, EasyRCurrencies.defaultCurrency);
    });

    test('defaults businessName to empty string when absent', () {
      final map = settings.toMapWithId();
      map['businessName'] = null;
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.businessName, '');
    });

    test('defaults taxRate to 0 when absent', () {
      final map = settings.toMapWithId();
      map['taxRate'] = null;
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.taxRate, 0.0);
    });

    test('defaults shippingCost to 0 when absent', () {
      final map = settings.toMapWithId();
      map['shippingCost'] = null;
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.shippingCost, 0.0);
    });
  });

  group('SettingsModel isActive field', () {
    test('defaults isActive to true when key absent', () {
      final map = SettingsModel(userId: 'u2').toMap()..remove('isActive');
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.isActive, isTrue);
    });

    test('defaults isActive to true when value is null', () {
      final map = SettingsModel(userId: 'u2').toMap();
      map['isActive'] = null;
      final restored = SettingsModel.fromSnapshot(map);
      expect(restored.isActive, isTrue);
    });

    test('preserves isActive false', () {
      final model = SettingsModel(userId: 'u3', isActive: false);
      final restored = SettingsModel.fromSnapshot(model.toMap());
      expect(restored.isActive, isFalse);
    });

    test('toMap includes isActive', () {
      final model = SettingsModel(userId: 'u4', isActive: false);
      expect(model.toMap().containsKey('isActive'), isTrue);
      expect(model.toMap()['isActive'], isFalse);
    });

    test('toMapWithId includes isActive', () {
      final model = SettingsModel(userId: 'u5', isActive: true);
      expect(model.toMapWithId().containsKey('isActive'), isTrue);
      expect(model.toMapWithId()['isActive'], isTrue);
    });
  });
}
