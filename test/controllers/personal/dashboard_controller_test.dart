import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'personal_support.dart';

class MockOrderRepo extends GetxController with Mock implements OrderRepository {}

class MockProductRepo extends GetxController with Mock implements ProductRepository {}

class MockCategoryRepo extends GetxController with Mock implements CategoryRepository {}

class MockSettingsRepo extends GetxController with Mock implements SettingsRepository {}

OrderModel order(double amount, OrderStatus status, DateTime date) => OrderModel(
      userId: 'u',
      totalAmount: amount,
      taxCost: 0,
      shippingCost: 0,
      orderDate: date,
      status: status,
    );

void main() {
  late MockOrderRepo orderRepo;
  late MockProductRepo productRepo;

  setUp(() async {
    await setUpPersonalDeps();
    orderRepo = putRepo<OrderRepository>(MockOrderRepo()) as MockOrderRepo;
    productRepo = putRepo<ProductRepository>(MockProductRepo()) as MockProductRepo;
    final categoryRepo = putRepo<CategoryRepository>(MockCategoryRepo()) as MockCategoryRepo;
    when(() => categoryRepo.getAllCategories()).thenAnswer((_) async => []);
    putRepo<SettingsRepository>(MockSettingsRepo());
    final settings = SettingsController()..settings.value = SettingsModel(userId: 'a', userRole: 'admin');
    sl.registerSingleton<SettingsController>(settings);
  });

  tearDown(tearDownPersonalDeps);

  test('fetchItems computes status distribution, totals and revenue stats', () async {
    final now = DateTime.now();
    when(() => productRepo.getAllProducts()).thenAnswer((_) async => []);
    when(() => orderRepo.getAllOrders()).thenAnswer((_) async => [
          order(100, OrderStatus.delivered, now),
          order(300, OrderStatus.delivered, now),
          order(50, OrderStatus.pending, now),
        ]);
    final controller = DashboardController();

    final items = await controller.fetchItems();

    expect(items.length, 3);
    expect(controller.orderStatusData[OrderStatus.delivered], 2);
    expect(controller.orderStatusData[OrderStatus.pending], 1);
    expect(controller.orderStatusTotals[OrderStatus.delivered], 400);
    expect(controller.orderStatusTotals[OrderStatus.cancelled], 0);
    expect(controller.totalRevenue.value, greaterThan(0));
    expect(controller.weeklySales.length, 7);
    expect(controller.weeklySales.reduce((a, b) => a + b), 450);
    expect(controller.isLoadingD.value, isFalse);
  });

  test('fetchItems with no orders yields zeroed stats', () async {
    when(() => productRepo.getAllProducts()).thenAnswer((_) async => []);
    when(() => orderRepo.getAllOrders()).thenAnswer((_) async => []);
    final controller = DashboardController();

    await controller.fetchItems();

    expect(controller.totalRevenue.value, 0);
    expect(controller.avgOrderValue.value, 0);
    expect(controller.orderStatusData, isEmpty);
    expect(controller.weeklySales, everyElement(0));
  });
}
