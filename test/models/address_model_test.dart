import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:flutter_test/flutter_test.dart';

AddressModel _address() => AddressModel(
      id: 'a1',
      userId: 'u1',
      name: 'Alice',
      phoneNumber: '0612345678',
      street: '1 Rue de la Paix',
      city: 'Paris',
      state: 'IDF',
      postalCode: '75001',
      country: 'France',
      selectedAddress: true,
      createdAt: DateTime(2024, 1, 1),
    );

void main() {
  group('AddressModel.empty()', () {
    test('creates with empty required strings', () {
      final a = AddressModel.empty();
      expect(a.userId, '');
      expect(a.street, '');
      expect(a.city, '');
    });
  });

  group('AddressModel toString()', () {
    test('formats as comma-separated address', () {
      final str = _address().toString();
      expect(str, contains('Paris'));
      expect(str, contains('France'));
      expect(str, contains('75001'));
    });
  });

  group('AddressModel toMap / fromSnapshot round-trip', () {
    test('restores fields present in toMapWithId', () {
      // selectedAddress is NOT written by toMapWithId (omitted intentionally —
      // the DB manages it). Build a full snapshot manually.
      final a = _address();
      final map = {
        ...a.toMapWithId(),
        'selectedAddress': a.selectedAddress,
      };
      final restored = AddressModel.fromSnapshot(map);
      expect(restored.id, 'a1');
      expect(restored.userId, 'u1');
      expect(restored.name, 'Alice');
      expect(restored.phoneNumber, '0612345678');
      expect(restored.street, '1 Rue de la Paix');
      expect(restored.city, 'Paris');
      expect(restored.state, 'IDF');
      expect(restored.postalCode, '75001');
      expect(restored.country, 'France');
      expect(restored.selectedAddress, isTrue);
      expect(restored.createdAt, DateTime(2024, 1, 1));
    });

    test('toMap does not include id', () {
      final map = _address().toMap();
      expect(map.containsKey('id'), isFalse);
    });

    test('handles null createdAt', () {
      final a = AddressModel(
        userId: 'u1', name: 'Bob', phoneNumber: '123', street: '1 Main St',
        city: 'NY', state: 'NY', postalCode: '10001', country: 'US',
      );
      final map = a.toMapWithId();
      final restored = AddressModel.fromSnapshot(map);
      expect(restored.createdAt, isNull);
    });

    test('defaults selectedAddress to false when absent', () {
      final map = _address().toMapWithId();
      map.remove('selectedAddress');
      final restored = AddressModel.fromSnapshot(map);
      expect(restored.selectedAddress, isFalse);
    });
  });

  group('AddressModel.formattedCreatedAt', () {
    test('returns non-empty string', () {
      expect(_address().formattedCreatedAt, isNotEmpty);
    });
  });
}
