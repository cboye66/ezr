import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/features/auth/data/models/user_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final user = UserModel(id: 'u1', email: 'a@b.com', username: 'alice');

  test('starts as AppUserInitial', () {
    expect(AppUserCubit().state, isA<AppUserInitial>());
  });

  test('updateUser(user) emits AppUserLoggedIn', () async {
    final cubit = AppUserCubit();
    cubit.updateUser(user);
    final state = cubit.state as AppUserLoggedIn;
    expect(state.userEntity.email, 'a@b.com');
    await cubit.close();
  });

  test('updateUser(null) after login returns to AppUserInitial', () async {
    final cubit = AppUserCubit();
    final emitted = <Type>[];
    final sub = cubit.stream.listen((s) => emitted.add(s.runtimeType));
    cubit.updateUser(user);
    cubit.updateUser(null);
    await Future<void>.delayed(Duration.zero);
    expect(emitted, [AppUserLoggedIn, AppUserInitial]);
    await sub.cancel();
    await cubit.close();
  });

  group('UserModel', () {
    test('fromJson prefers userId, falls back to id, defaults empty', () {
      expect(UserModel.fromJson({'userId': 'x', 'id': 'y'}).id, 'x');
      expect(UserModel.fromJson({'id': 'y'}).id, 'y');
      final empty = UserModel.fromJson({});
      expect([empty.id, empty.email, empty.username], ['', '', '']);
    });

    test('copyWith overrides only given fields', () {
      final c = user.copyWith(username: 'bob');
      expect([c.id, c.email, c.username], ['u1', 'a@b.com', 'bob']);
    });
  });
}
