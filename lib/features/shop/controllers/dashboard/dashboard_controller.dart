import 'dart:math';

import 'package:easyriz/features/shop/models/orders/order_model.dart' show OrderModel;
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {

  static DashboardController get instance => Get.find<DashboardController>();
  final RxList<double> weeklySales = <double>[].obs;
  final RxMap<OrderStatus, int> orderStatusData = <OrderStatus, int>{}.obs;
  final RxMap<OrderStatus, double> orderStatusTotals = <OrderStatus, double>{}.obs;


  //var rng = Random();
  static final List<OrderModel> orders = EasyRHelperFunctions.generateOrders(26);
   
  static final List<OrderModel> ordersa = [
    OrderModel(
      id: "ER24-000125286",
      status: OrderStatus.processing,
      totalAmount: 365,
      orderDate: DateTime(2025, 12, 2, 13, 12, 2),
      deliveryDate: DateTime(2025, 12, 17, 3, 2, 12), userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125287",
      status: OrderStatus.processing,
      totalAmount: 25,
      orderDate: DateTime(2025, 2, 2, 3, 2, 2),
      deliveryDate: DateTime(2025, 2, 6, 4, 5, 2), userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125288",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125289",
      status: OrderStatus.delivered,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125290",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),        
    OrderModel(
      id: "ER24-000125291",
      status: OrderStatus.cancelled,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125292",
      status: OrderStatus.pending,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),    
    OrderModel(
      id: "ER24-000125293",
      status: OrderStatus.shipped,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125294",
      status: OrderStatus.shipped,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125286",
      status: OrderStatus.processing,
      totalAmount: 215,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125287",
      status: OrderStatus.processing,
      totalAmount: 225,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125288",
      status: OrderStatus.processing,
      totalAmount: 222,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125289",
      status: OrderStatus.delivered,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125290",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),        
    OrderModel(
      id: "ER25-000125291",
      status: OrderStatus.cancelled,
      totalAmount: 225,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125292",
      status: OrderStatus.pending,
      totalAmount: 135,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),    
    OrderModel(
      id: "ER25-000125293",
      status: OrderStatus.shipped,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125294",
      status: OrderStatus.shipped,
      totalAmount: 285,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),    
    OrderModel(
      id: "ER24-000125386",
      status: OrderStatus.processing,
      totalAmount: 129,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125387",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125488",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125489",
      status: OrderStatus.delivered,
      totalAmount: 405,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125490",
      status: OrderStatus.processing,
      totalAmount: 295,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),        
    OrderModel(
      id: "ER24-000125491",
      status: OrderStatus.cancelled,
      totalAmount: 465,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125492",
      status: OrderStatus.pending,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),    
    OrderModel(
      id: "ER24-000125493",
      status: OrderStatus.shipped,
      totalAmount: 325,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER24-000125494",
      status: OrderStatus.shipped,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125486",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125487",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125488",
      status: OrderStatus.processing,
      totalAmount: 215,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125489",
      status: OrderStatus.delivered,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125490",
      status: OrderStatus.processing,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),        
    OrderModel(
      id: "ER25-000125491",
      status: OrderStatus.cancelled,
      totalAmount: 26,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125492",
      status: OrderStatus.pending,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),    
    OrderModel(
      id: "ER25-000125493",
      status: OrderStatus.shipped,
      totalAmount: 265,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
    OrderModel(
      id: "ER25-000125494",
      status: OrderStatus.shipped,
      totalAmount: 65,
      orderDate: DateTime(2025, 12, 2, 23, 2, 2),
      deliveryDate: DateTime(2025, 12, 7, 23, 2, 2),userId: '1', taxCost: 0, shippingCost: 0,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    _calculateWeeklySales();
    _calculateOrderStatusDistribution();
  }

  void _calculateWeeklySales() {
    // Dummy data for weekly sales
    //weeklySales.addAll([1500.0, 2300.0, 1800.0, 2000.0, 2500.0, 3000.0, 2800.0]);

    weeklySales.value = List<double>.filled(7, 0.0);

    for (var order in orders) {
      // Simulate sales data
      //final DateTime orderWeekStart = EasyRHelperFunctions.getStartOfWeek(order.orderDate);
      final DateTime orderWeekStart = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day - 6, 0, 0, 0, 0, 0);
      
      if(orderWeekStart.isBefore(DateTime.now()) && orderWeekStart.isAfter(DateTime.now().subtract(const Duration(days: 7)))) {
        int dayIndex = (order.orderDate.weekday - 1) % 7; // Monday = 0, Sunday = 6
        
        dayIndex = dayIndex < 0 ? 0 : dayIndex;

        weeklySales[dayIndex] += order.totalAmount;
      }
    }
  }

  void _calculateOrderStatusDistribution() {
    orderStatusData.clear();
    orderStatusTotals.value = { for (var status in OrderStatus.values) status : 0.0 };

    for( var order in orders) {
      // count orders
      final status = order.status;
      orderStatusData[status] =(orderStatusData[status] ?? 0) + 1;

      orderStatusTotals[status] = (orderStatusTotals[status] ?? 0) + order.totalAmount;
    }
  }
}

