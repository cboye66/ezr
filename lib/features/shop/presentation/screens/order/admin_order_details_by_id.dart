import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/responsive/order_details_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/responsive/order_details_mobile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Named-route entry point for retailer FCM tap-to-open.
/// Expects Get.arguments to be the order ID string.
class AdminOrderDetailsByIdScreen extends StatelessWidget {
  const AdminOrderDetailsByIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderId = Get.arguments as String?;
    if (orderId == null || orderId.isEmpty) {
      return const Scaffold(body: Center(child: Text('Order not found')));
    }
    return FutureBuilder<OrderModel?>(
      future: OrderRepository.instance.fetchOrderById(orderId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        final order = snapshot.data;
        if (order == null) {
          return const Scaffold(body: Center(child: Text('Order not found')));
        }
        return EResponsiveTemplate2(
          desktop: OrderDetailsDesktopScreen(order: order),
          mobile: OrderDetailsMobileScreen(order: order),
        );
      },
    );
  }
}
