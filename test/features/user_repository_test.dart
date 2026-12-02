import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:postgrest/postgrest.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

class _TestUserRepository extends UserRepository {
  final SupabaseClient _client;
  _TestUserRepository(this._client) : super();

  @override
  SupabaseClient get supabaseClient => _client;
}

void main() {
  late MockSupabaseClient supabase;
  late MockGoTrueClient auth;
  late _TestUserRepository repo;

  const kUserId = 'uuid-user-1';
  const kCurrentUserId = 'uuid-caller-1';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();
    auth = MockGoTrueClient();
    when(() => supabase.auth).thenAnswer((_) => auth);

    sl.registerSingleton<SupabaseClient>(supabase);
    repo = _TestUserRepository(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  group('deleteUser', () {
    test('succeeds when Supabase call returns normally', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      // Should not throw
      await expectLater(repo.deleteUser(kUserId), completes);
    });

    test('passes empty string when userId is null', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      // Should not throw (null coalesces to '')
      await expectLater(repo.deleteUser(null), completes);
    });

    test('throws Exception when Supabase call fails', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(
        throwOn: PostgrestException(message: 'connection error', code: '500'),
      );
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      await expectLater(
        repo.deleteUser(kUserId),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('updateUserRole', () {
    test('throws Exception containing Forbidden when caller role is viewer', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kCurrentUserId);

      // settings query returns viewer role for the current user
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [{'userRole': UserRole.viewer.name}]);
      stubQueryBuilder(supabase, 'settings', sqb, fb);

      await expectLater(
        repo.updateUserRole(kUserId, UserRole.admin),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Forbidden'),
        )),
      );
    });
  });

  group('getAllUsers', () {
    test('returns empty list when profiles table is empty', () async {
      // profiles query
      final sqb1 = MockSupabaseQueryBuilder();
      final fb1 = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb1, fb1);

      final result = await repo.getAllUsers();

      expect(result, isEmpty);
    });

    test('maps userIds correctly and merges settings roles', () async {
      final profileRows = [
        {'userId': kUserId, 'username': 'alice', 'profileImage': null, 'createdAt': null},
      ];
      final settingsRows = [
        {'userId': kUserId, 'userRole': UserRole.admin.name},
      ];

      // profiles query
      final sqb1 = MockSupabaseQueryBuilder();
      final fb1 = FakeFilterBuilder(rows: profileRows);
      stubQueryBuilder(supabase, 'profiles', sqb1, fb1);

      // settings query
      final sqb2 = MockSupabaseQueryBuilder();
      final fb2 = FakeFilterBuilder(rows: settingsRows);
      stubQueryBuilder(supabase, 'settings', sqb2, fb2);

      final result = await repo.getAllUsers();

      expect(result.length, 1);
      expect(result.first.id, kUserId);
      expect(result.first.userRole, UserRole.admin);
    });
  });
}
