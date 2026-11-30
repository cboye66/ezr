import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_stats.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart'
    show OrderModel;
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';

class DashboardController extends EasyRBaseController<OrderModel> {
  static DashboardController get instance => Get.find<DashboardController>();

  RxBool isLoadingD = false.obs;
  final orderController = Get.put(OrderController());
  final productController = Get.put(ProductController());

  final RxList<double> weeklySales = <double>[].obs;
  final RxMap<OrderStatus, int> orderStatusData = <OrderStatus, int>{}.obs;
  final RxMap<OrderStatus, double> orderStatusTotals =
      <OrderStatus, double>{}.obs;

  // Live computed stats
  final RxDouble totalRevenue = 0.0.obs;
  final RxDouble avgOrderValue = 0.0.obs;
  final RxInt activeProducts = 0.obs;
  final RxDouble revenueThisMonth = 0.0.obs;
  final RxDouble revenueLastMonth = 0.0.obs;
  final RxDouble revenueDelta = double.nan.obs;

  static final List<OrderModel> orders =
      EasyRHelperFunctions.generateOrders(26);

  @override
  Future<List<OrderModel>> fetchItems() async {
    isLoadingD.value = true;

    if (productController.allItems.isEmpty) {
      await productController.fetchItems();
    }

    if (orderController.allItems.isEmpty) {
      await orderController.fetchItems();
    }

    _calculateWeeklySales();
    _calculateOrderStatusDistribution();
    _computeStats();

    isLoadingD.value = false;
    return orderController.allItems;
  }

  void _computeStats() {
    final stats = computeDashboardStats(orderController.allItems, DateTime.now());
    totalRevenue.value = stats.totalRevenue;
    avgOrderValue.value = stats.avgOrderValue;
    activeProducts.value = productController.allItems.length;
    revenueThisMonth.value = stats.revenueThisMonth;
    revenueLastMonth.value = stats.revenueLastMonth;
    revenueDelta.value = stats.revenueDelta;
  }

  void _calculateWeeklySales() {
    weeklySales.value = List<double>.filled(7, 0.0);

    for (var order in orderController.allItems) {
      final DateTime orderWeekStart = DateTime(DateTime.now().year,
          DateTime.now().month, DateTime.now().day - 6, 0, 0, 0, 0, 0);

      if (orderWeekStart.isBefore(DateTime.now()) &&
          orderWeekStart
              .isAfter(DateTime.now().subtract(const Duration(days: 7)))) {
        int dayIndex =
            (order.orderDate!.weekday - 1) % 7;

        dayIndex = dayIndex < 0 ? 0 : dayIndex;

        weeklySales[dayIndex] += order.totalAmount;
      }
    }
  }

  void _calculateOrderStatusDistribution() {
    orderStatusData.clear();
    orderStatusTotals.value = {
      for (var status in OrderStatus.values) status: 0.0
    };

    for (var order in orderController.allItems) {
      final status = order.status;
      orderStatusData[status] = (orderStatusData[status] ?? 0) + 1;
      orderStatusTotals[status] =
          (orderStatusTotals[status] ?? 0) + order.totalAmount;
    }
  }

  @override
  bool containsSearchQuery(OrderModel item, String query) => false;

  @override
  Future<void> deleteItem(OrderModel item) async {}
}
