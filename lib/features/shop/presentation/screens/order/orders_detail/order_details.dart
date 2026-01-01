import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/responsive/order_details_desktop.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/responsive/order_details_mobile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = Get.arguments;
    return EResponsiveTemplate2(
      desktop: OrderDetailsDesktopScreen(order: order),
      mobile: OrderDetailsMobileScreen(order: order),
    );
  }
} 