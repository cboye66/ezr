import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/customer_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_info.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_items.dart';
import 'package:easyriz/features/shop/presentation/screens/order/orders_detail/widgets/order_transaction.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class OrderDetailsDesktopScreen extends StatelessWidget {
  const OrderDetailsDesktopScreen({super.key, required this.order});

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
              EasyRBreadcrumbsWithHeader(returnToPreviousScreen: true, heading: 'Your order: ${order.id}', breadcrumbItems: const [BaseRoutes.orders, 'Order Details']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              // Add more widgets here to display order details

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                    
                      children: [
                        OrderInfo(order: order),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),
                        OrderItems(order: order),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),
                        OrderTransaction(order: order),
                        // Add more order details as needed
                      ],
                    ),
                  ),
                  const SizedBox(width: EasyRSizes.spaceBtwSections),
                  Expanded(
                    child: Column(
                      children: [
                        CustomerInfo(order: order),
                        const SizedBox(height: EasyRSizes.spaceBtwSections),
                        //OrderInvoices(order: order),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}