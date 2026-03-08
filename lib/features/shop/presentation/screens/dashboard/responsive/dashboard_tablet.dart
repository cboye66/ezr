import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/dashboard_cards.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/order_status.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/recent_orders.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/widgets/weekly_sales.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class DashboardTabletScreen extends StatelessWidget {
  const DashboardTabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dashboard',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          // Add more dashboard widgets here
          const Row(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: EasyRCard(title: 'Sales Total', subTitle: 'FCFA 366.3', stats: '12.5',)),
              SizedBox(width: EasyRSizes.spaceBtwItems),
              Expanded(child: EasyRCard(title: 'Average Sales', subTitle: 'FCFA 366.3', stats: '12.5',)),

            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          const Row(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: EasyRCard(title: 'Total orders', subTitle: '45', stats: '32',)),
              SizedBox(width: EasyRSizes.spaceBtwItems),
              Expanded(child: EasyRCard(title: 'Visitors', subTitle: '75,425', stats: '46',)),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          const DashboardWeeklySalesGraph(),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          const OrderStatusPieChart(),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          const DashboardRecentOrders(),          
        ],
      ),
    );
  }
}

