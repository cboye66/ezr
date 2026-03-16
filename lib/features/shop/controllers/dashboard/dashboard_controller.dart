import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart'
    show OrderModel;
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';

class DashboardController extends EasyRBaseController<OrderModel> {
  static DashboardController get instance => Get.find<DashboardController>();
  
  RxBool isLoadingD = false.obs;
  final orderController = Get.put(OrderController());

  final RxList<double> weeklySales = <double>[].obs;
  final RxMap<OrderStatus, int> orderStatusData = <OrderStatus, int>{}.obs;
  final RxMap<OrderStatus, double> orderStatusTotals =
      <OrderStatus, double>{}.obs;

  //var rng = Random();
  static final List<OrderModel> orders =
      EasyRHelperFunctions.generateOrders(26);

  @override
  Future<List<OrderModel>> fetchItems() async {
    isLoadingD.value = true;
    if (orderController.allItems.isEmpty) {
      await orderController.fetchItems();
    }

    _calculateWeeklySales();

    _calculateOrderStatusDistribution();
    isLoadingD.value = true;
    return orderController.allItems;
  }

  void _calculateWeeklySales() {
    // Dummy data for weekly sales
    //weeklySales.addAll([1500.0, 2300.0, 1800.0, 2000.0, 2500.0, 3000.0, 2800.0]);

    weeklySales.value = List<double>.filled(7, 0.0);

    for (var order in orderController.allItems) {
      // Simulate sales data
      //final DateTime orderWeekStart = EasyRHelperFunctions.getStartOfWeek(order.orderDate);
      final DateTime orderWeekStart = DateTime(DateTime.now().year,
          DateTime.now().month, DateTime.now().day - 6, 0, 0, 0, 0, 0);

      if (orderWeekStart.isBefore(DateTime.now()) &&
          orderWeekStart
              .isAfter(DateTime.now().subtract(const Duration(days: 7)))) {
        int dayIndex =
            (order.orderDate!.weekday - 1) % 7; // Monday = 0, Sunday = 6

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
      // count orders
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
