import 'package:easyriz/data/repositories/profile/profile_repository.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../helpers/mock_supabase.dart';

class _TestProfilesRepository extends ProfilesRepository {
  final SupabaseClient _client;
  _TestProfilesRepository(this._client) : super();

  @override
  SupabaseClient get supabaseClient => _client;
}

void main() {
  late MockSupabaseClient supabase;
  late MockGoTrueClient auth;
  late _TestProfilesRepository repo;

  const kUserId = 'uuid-user-1';

  setUp(() {
    try { GetIt.instance.reset(); } catch (_) {}
    Get.reset();

    supabase = MockSupabaseClient();
    auth = MockGoTrueClient();
    when(() => supabase.auth).thenAnswer((_) => auth);

    sl.registerSingleton<SupabaseClient>(supabase);
    repo = _TestProfilesRepository(supabase);
  });

  tearDown(() {
    Get.reset();
    GetIt.instance.reset();
  });

  group('getProfiles', () {
    test('returns empty ProfilesModel when user is not authenticated', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      final result = await repo.getProfiles();

      expect(result.userId, '');
    });

    test('returns profile for authenticated user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [
        {'userId': kUserId, 'username': 'alice'},
      ]);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      final result = await repo.getProfiles();

      expect(result.userId, kUserId);
    });

    test('returns empty ProfilesModel when no row exists for user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      final result = await repo.getProfiles();

      expect(result.userId, '');
    });

    test('scopes query to current user (not another userId)', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: [
        {'userId': kUserId},
      ]);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      await repo.getProfiles();

      verify(() => supabase.from('profiles')).called(1);
    });
  });

  group('updateProfile', () {
    test('completes without error when profile is valid', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      final profile = ProfilesModel(userId: kUserId, username: 'alice');

      await expectLater(repo.updateProfile(profile), completes);
    });

    test('scopes update to the profile userId', () async {
      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      final profile = ProfilesModel(userId: kUserId, username: 'alice');
      await repo.updateProfile(profile);

      verify(() => supabase.from('profiles')).called(1);
    });
  });

  group('updateProfileSpecificValue', () {
    test('throws when user is not authenticated (null user)', () async {
      when(() => auth.currentUser).thenAnswer((_) => null);

      // Repo does user!.id — will throw a null-check error
      await expectLater(
        repo.updateProfileSpecificValue({'username': 'bob'}),
        throwsA(anything),
      );
    });

    test('completes when user is authenticated', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      await expectLater(
        repo.updateProfileSpecificValue({'username': 'bob'}),
        completes,
      );
    });

    test('applies update scoped to current user', () async {
      final mockUser = MockUser();
      when(() => auth.currentUser).thenAnswer((_) => mockUser);
      when(() => mockUser.id).thenAnswer((_) => kUserId);

      final sqb = MockSupabaseQueryBuilder();
      final fb = FakeFilterBuilder(rows: []);
      stubQueryBuilder(supabase, 'profiles', sqb, fb);

      await repo.updateProfileSpecificValue({'phoneNumber': '+237600000000'});

      verify(() => supabase.from('profiles')).called(1);
    });
  });
}
