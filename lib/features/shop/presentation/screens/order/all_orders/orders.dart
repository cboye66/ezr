import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/responsive/orders_desktop.dart';
import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      desktop: OrdersDesktopScreen(),
    );
  }
}