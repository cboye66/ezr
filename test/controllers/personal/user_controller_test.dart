import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockUserRepo extends GetxController with Mock implements UserRepository {}

UserModel user(String id, String name, String email) =>
    UserModel(id: id, username: name, email: email, phoneNumber: '');

void main() {
  late MockUserRepo repo;
  late CustomerController controller;

  setUpAll(() => registerFallbackValue(UserRole.viewer));

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<UserRepository>(MockUserRepo()) as MockUserRepo;
    controller = CustomerController();
  });

  tearDown(tearDownPersonalDeps);

  test('containsSearchQuery matches username or email', () {
    final u = user('1', 'Alice', 'a@x.com');
    expect(controller.containsSearchQuery(u, 'ALI'), isTrue);
    expect(controller.containsSearchQuery(u, '@X.COM'), isTrue);
    expect(controller.containsSearchQuery(u, 'bob'), isFalse);
  });

  test('fetchItem finds by id and throws when missing', () {
    controller.allItems.add(user('1', 'Alice', 'a@x.com'));
    expect(controller.fetchItem('1').username, 'Alice');
    expect(() => controller.fetchItem('nope'), throwsStateError);
  });

  test('updateUserRole ignores users without an id', () async {
    await controller.updateUserRole(user('', 'A', 'a@x.com'), UserRole.admin);
    verifyNever(() => repo.updateUserRole(any(), any()));
  });

  testWidgets('updateUserRole persists and mutates the cached user', (tester) async {
    await pumpLocalizedApp(tester);
    final u = user('1', 'Alice', 'a@x.com');
    controller.allItems.add(u);
    when(() => repo.updateUserRole('1', UserRole.editor)).thenAnswer((_) async {});

    await controller.updateUserRole(u, UserRole.editor);
    await tester.pump(const Duration(seconds: 5));

    expect(controller.allItems.first.userRole, UserRole.editor);
  });

  testWidgets('updateUserRole leaves the role unchanged on failure', (tester) async {
    await pumpLocalizedApp(tester);
    final u = user('1', 'Alice', 'a@x.com');
    controller.allItems.add(u);
    when(() => repo.updateUserRole(any(), any())).thenThrow(Exception('denied'));

    await controller.updateUserRole(u, UserRole.admin);
    await tester.pump(const Duration(seconds: 5));

    expect(u.userRole, UserRole.viewer);
  });
}
