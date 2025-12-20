import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/table/data_table.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class DashboardRecentOrders extends StatelessWidget {
  const DashboardRecentOrders({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Recent Orders", style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          const DashboardOrderTable(),
        ],
      )
    );
  }
}