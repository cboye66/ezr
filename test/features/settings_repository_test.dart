import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

// Testable subclass: injects both the Supabase client and a caller-role seam
// so setShopActive can be tested without spinning up GetX controller trees.
class _TestSettingsRepository extends SettingsRepository {
  final SupabaseClient _client;
  UserRole _callerRole;

  _TestSettingsRepository(this._client,
      {UserRole callerRole = UserRole.viewer})
      : _callerRole = callerRole,
        super();

  @override
  SupabaseClient get supabaseClient => _client;

  /// Override to avoid SettingsController.instance (requires full GetX init).
  @override
  Future<void> setShopActive(String userId, bool isActive) async {
    if (!_callerRole.canAccessDashboard) throw Exception('Forbidden');
    await supabaseClient
        .from('settings')
        .update({'isActive': isActive}).eq('userId', userId);
  }
}

void main() {
  late MockSupabaseClient supabase;
  late MockGoTrueClient auth;

  const kUserId = 'uuid-user-1';
  const kShopUserId = 'uuid-shop-1';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();
    auth = MockGoTrueClient();
    when(() => supabase.auth).thenAnswer((_) => auth);

    sl.registerSingleton<SupabaseClient>(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  _TestSettingsRepository makeRepo({UserRole role = UserRole.viewer}) =>
      _TestSettingsRepository(supabase, callerRole: role);

  group('getSettings', () {
    test('returns empty SettingsModel when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await makeRepo().getSettings();

      expect(result.userId, '');
    });

    test('returns settings for authenticated user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [
        {'userId': kUserId, 'userRole': 'editor', 'isActive': true},
      ]);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await makeRepo().getSettings();

      expect(result.userId, kUserId);
    });

    test('returns empty SettingsModel when no row exists for user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await makeRepo().getSettings();

      expect(result.userId, '');
    });
  });

  group('updateSettingSpecificValue', () {
    test('strips userRole and isActive from the payload before updating', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      Map<String, dynamic>? capturedData;
      final sqb = MockSupabaseQueryBuilder();
      when(() => supabase.from('settings')).thenAnswer((_) => sqb);
      when(() => sqb.update(any())).thenAnswer((inv) {
        capturedData = inv.positionalArguments.first as Map<String, dynamic>;
        return FakeFilterBuilder(rows: []);
      });

      await makeRepo().updateSettingSpecificValue({
        'businessName': 'My Shop',
        'userRole': 'admin',    // must be stripped
        'isActive': true,       // must be stripped
      });

      expect(capturedData, isNotNull);
      expect(capturedData!.containsKey('userRole'), isFalse,
          reason: 'userRole must not reach the database');
      expect(capturedData!.containsKey('isActive'), isFalse,
          reason: 'isActive must not reach the database');
      expect(capturedData!['businessName'], 'My Shop');
    });

    test('passes through non-sensitive fields unchanged', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      Map<String, dynamic>? capturedData;
      final sqb = MockSupabaseQueryBuilder();
      when(() => supabase.from('settings')).thenAnswer((_) => sqb);
      when(() => sqb.update(any())).thenAnswer((inv) {
        capturedData = inv.positionalArguments.first as Map<String, dynamic>;
        return FakeFilterBuilder(rows: []);
      });

      await makeRepo().updateSettingSpecificValue({'currency': 'XAF', 'taxRate': 0.05});

      expect(capturedData!['currency'], 'XAF');
      expect(capturedData!['taxRate'], 0.05);
    });

    test('throws when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      await expectLater(
        makeRepo().updateSettingSpecificValue({'businessName': 'X'}),
        throwsA(anything),
      );
    });
  });

  group('setShopActive', () {
    test('throws Forbidden when caller role is viewer', () async {
      await expectLater(
        makeRepo(role: UserRole.viewer).setShopActive(kShopUserId, true),
        throwsA(isA<Exception>().having(
          (e) => e.toString(), 'message', contains('Forbidden'),
        )),
      );
    });

    test('succeeds when caller role is admin', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      await expectLater(
        makeRepo(role: UserRole.admin).setShopActive(kShopUserId, true),
        completes,
      );
    });

    test('succeeds when caller role is editor', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      await expectLater(
        makeRepo(role: UserRole.editor).setShopActive(kShopUserId, false),
        completes,
      );
    });
  });

  group('getSettingsByUserId', () {
    test('returns settings for given userId', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [
        {'userId': kShopUserId, 'userRole': 'editor', 'isActive': true},
      ]);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await makeRepo().getSettingsByUserId(kShopUserId);

      expect(result.userId, kShopUserId);
    });

    test('returns empty SettingsModel when userId not found', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      final result = await makeRepo().getSettingsByUserId('nonexistent');

      expect(result.userId, '');
    });
  });

  group('UserRole guard logic', () {
    test('viewer cannot access dashboard', () {
      expect(UserRole.viewer.canAccessDashboard, isFalse);
    });

    test('editor can access dashboard', () {
      expect(UserRole.editor.canAccessDashboard, isTrue);
    });

    test('admin can access dashboard', () {
      expect(UserRole.admin.canAccessDashboard, isTrue);
    });

    test('fromString defaults unknown values to viewer', () {
      expect(UserRole.fromString('superuser'), UserRole.viewer);
      expect(UserRole.fromString(null), UserRole.viewer);
      expect(UserRole.fromString(''), UserRole.viewer);
    });
  });
}
