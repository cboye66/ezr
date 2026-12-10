import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockOrderRepo extends GetxController with Mock implements OrderRepository {}

class MockSettingsRepo extends GetxController with Mock implements SettingsRepository {}

CartItemModel item(String shopUserId, String shopName) => CartItemModel(
      productId: 'p',
      title: 't',
      price: 100,
      quantity: 1,
      shopUserId: shopUserId,
      businessName: shopName,
    );

OrderModel order(String id, {List<CartItemModel> items = const [], Map<String, String>? shopUserIds, double amount = 100}) =>
    OrderModel(
      id: id,
      userId: 'buyer',
      docId: 'ER-$id',
      totalAmount: amount,
      taxCost: 0,
      shippingCost: 0,
      orderDate: DateTime(2026, 1, 1),
      status: OrderStatus.pending,
      items: items,
      shopUserIds: shopUserIds,
    );

void main() {
  late MockOrderRepo repo;
  late OrderController controller;

  void signInAs({required String role, String userId = 'shop1', String businessName = 'Shop A'}) {
    sl<SettingsController>().settings.value =
        SettingsModel(userId: userId, userRole: role, businessName: businessName);
  }

  setUp(() async {
    await setUpPersonalDeps();
    repo = putRepo<OrderRepository>(MockOrderRepo()) as MockOrderRepo;
    putRepo<SettingsRepository>(MockSettingsRepo());
    sl.registerSingleton<SettingsController>(SettingsController());
    controller = OrderController();
  });

  tearDown(tearDownPersonalDeps);

  group('fetchItems role filtering', () {
    final mine = order('1', items: [item('shop1', 'Shop A')]);
    final viaMap = order('2', shopUserIds: {'Shop A': 'shop1'});
    final other = order('3', items: [item('shop2', 'Shop B')]);

    setUp(() => when(() => repo.getAllOrders()).thenAnswer((_) async => [mine, viaMap, other]));

    test('admin sees everything', () async {
      signInAs(role: 'admin');
      expect((await controller.fetchItems()).length, 3);
    });

    test('editor sees only orders containing their shop', () async {
      signInAs(role: 'editor');
      expect((await controller.fetchItems()).map((o) => o.id), ['1', '2']);
    });

    test('non-admin without a userId sees nothing', () async {
      signInAs(role: 'editor', userId: '  ');
      expect(await controller.fetchItems(), isEmpty);
    });
  });

  group('sorting & search', () {
    test('sortByAmount and sortById', () {
      controller.filteredItems.assignAll([order('b', amount: 300), order('a', amount: 100), order('c', amount: 200)]);

      controller.sortByAmount(2, true);
      expect(controller.filteredItems.map((o) => o.id), ['a', 'c', 'b']);

      controller.sortByAmount(2, false);
      expect(controller.filteredItems.map((o) => o.id), ['b', 'c', 'a']);

      controller.sortById(0, true);
      expect(controller.filteredItems.map((o) => o.id), ['a', 'b', 'c']);
    });

    test('sortByItems orders by item count', () {
      controller.filteredItems.assignAll([
        order('x', items: [item('s', 'S'), item('s', 'S')]),
        order('y', items: [item('s', 'S')]),
      ]);
      controller.sortByItems(1, true);
      expect(controller.filteredItems.first.id, 'y');
    });

    test('containsSearchQuery matches the order id', () {
      expect(controller.containsSearchQuery(order('ABC-1'), 'abc'), isTrue);
      expect(controller.containsSearchQuery(order('ABC-1'), 'zzz'), isFalse);
    });
  });

  group('updateOrderStatus', () {
    setUp(() => when(() => repo.updateOrderSpecificValue(any(), any())).thenAnswer((_) async {}));

    testWidgets('admin changes the global status', (tester) async {
      await pumpLocalizedApp(tester);
      signInAs(role: 'admin');
      final o = order('1');
      controller.addItemToLists(o);

      await controller.updateOrderStatus(o, OrderStatus.shipped);
      await tester.pump(const Duration(seconds: 5));

      expect(o.status, OrderStatus.shipped);
      verify(() => repo.updateOrderSpecificValue('1', {'status': OrderStatus.shipped.toString()})).called(1);
      expect(controller.orderStatus.value, OrderStatus.shipped);
      expect(controller.statusLoader.value, isFalse);
    });

    testWidgets('retailer only updates its own shop entry, seeding other shops from the global status', (tester) async {
      await pumpLocalizedApp(tester);
      signInAs(role: 'editor');
      final o = order('1', items: [item('shop1', 'Shop A'), item('shop2', 'Shop B')]);

      await controller.updateOrderStatus(o, OrderStatus.delivered);
      await tester.pump(const Duration(seconds: 5));

      expect(o.status, OrderStatus.pending);
      expect(o.shopStatuses, {'Shop A': OrderStatus.delivered, 'Shop B': OrderStatus.pending});
    });

    testWidgets('retailer without a business name changes nothing remotely', (tester) async {
      await pumpLocalizedApp(tester);
      signInAs(role: 'editor', businessName: ' ');

      await controller.updateOrderStatus(order('1'), OrderStatus.delivered);
      await tester.pump(const Duration(seconds: 5));

      verifyNever(() => repo.updateOrderSpecificValue(any(), any()));
    });
  });
}
