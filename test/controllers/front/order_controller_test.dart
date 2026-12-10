import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/features/frontshop/controllers/order_controller.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'front_test_support.dart';

class MockOrderRepo extends Mock implements OrderRepository {}

class MockAddressController extends Mock implements AddressController {}

void main() {
  late MockOrderRepo repo;
  late FrontOrderController c;

  setUp(() async {
    await setUpFront();
    sl.registerSingleton<VariationController>(VariationController());
    sl.registerSingleton<AddressController>(MockAddressController());
    sl.registerSingleton<CheckoutController>(CheckoutController());
    Get.put(CartController());
    repo = putMockRepo<OrderRepository>(MockOrderRepo()) as MockOrderRepo;
    c = FrontOrderController();
  });

  tearDown(tearDownFront);

  test('fetchUserOrders returns repository orders', () async {
    final order = OrderModel(
        userId: 'u', docId: 'ER-1', totalAmount: 10, taxCost: 0, shippingCost: 0, status: OrderStatus.pending, orderDate: DateTime(2024));
    when(() => repo.fetchUserOrders()).thenAnswer((_) async => [order]);

    expect(await c.fetchUserOrders(), [order]);
  });

  testWidgets('fetchUserOrders returns [] when repository fails', (tester) async {
    await pumpGetApp(tester);
    when(() => repo.fetchUserOrders()).thenThrow(Exception('x'));

    expect(await c.fetchUserOrders(), isEmpty);
    await drainSnackbars(tester);
  });
}
