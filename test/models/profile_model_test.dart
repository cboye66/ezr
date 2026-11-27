import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfilesModel toMap / fromSnapshot round-trip', () {
    final profile = ProfilesModel(
      id: 'pr1',
      userId: 'u1',
      username: 'alice',
      profileImage: 'https://example.com/alice.png',
      statusMessage: 'Hello!',
      preferredCurrency: 'EUR',
      preferredLanguage: 'fr',
    );

    test('toMap does not include id', () {
      final map = profile.toMap();
      expect(map.containsKey('id'), isFalse);
    });

    test('toMapWithId includes id', () {
      final map = profile.toMapWithId();
      expect(map['id'], 'pr1');
    });

    test('restores all fields via fromSnapshot', () {
      final map = profile.toMapWithId();
      final restored = ProfilesModel.fromSnapshot(map);
      expect(restored.userId, 'u1');
      expect(restored.username, 'alice');
      expect(restored.profileImage, 'https://example.com/alice.png');
      expect(restored.statusMessage, 'Hello!');
      expect(restored.preferredCurrency, 'EUR');
      expect(restored.preferredLanguage, 'fr');
    });

    test('defaults preferredCurrency to FCFA when absent', () {
      final map = profile.toMapWithId()..remove('preferredCurrency');
      final restored = ProfilesModel.fromSnapshot(map);
      expect(restored.preferredCurrency, EasyRCurrencies.defaultCurrency);
    });

    test('defaults preferredLanguage to en when absent', () {
      final map = profile.toMapWithId()..remove('preferredLanguage');
      final restored = ProfilesModel.fromSnapshot(map);
      expect(restored.preferredLanguage, 'en');
    });

    test('handles null optional fields', () {
      final minimal = ProfilesModel(id: 'pr2', userId: 'u2');
      final map = minimal.toMapWithId();
      final restored = ProfilesModel.fromSnapshot(map);
      expect(restored.username, isNull);
      expect(restored.profileImage, isNull);
      expect(restored.statusMessage, isNull);
    });
  });
}
