import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/customer_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_items.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_transaction.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class FrontOrderDetails extends StatelessWidget {
  const FrontOrderDetails({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderInfo(order: order, orderStatusChangeable: false),
              const SizedBox(height: EasyRSizes.spaceBtwSections  * 0.7),
              OrderItems(order: order),
              const SizedBox(height: EasyRSizes.spaceBtwSections  * 0.7),
              OrderTransaction(order: order),
              const SizedBox(height: EasyRSizes.spaceBtwSections  * 0.7),
              CustomerInfo(order: order),
              const SizedBox(height: EasyRSizes.spaceBtwSections  * 0.7),
            ],
          ),
        ),
      ),
    );
  }
}