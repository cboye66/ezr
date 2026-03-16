import 'dart:math';

import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderRows extends DataTableSource {
  @override
  DataRow? getRow(int index) {
    final order = DashboardController.instance.orderController.allItems[index];
    return DataRow2(
      cells: [
        DataCell(
          Text(order.docId, style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary))
        ),
        DataCell(Text(order.formattedOrderDate)),

        DataCell(Text(order.items.length.toString())),
        DataCell(
          EasyRoundedContainer(
            radius: EasyRSizes.cardRadiusSm,
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.xs, horizontal: EasyRSizes.md),
            backgroundColor: EasyRHelperFunctions.getOrderStatusColor(order.status).withAlpha(20),
            child: Text(
              EasyRHelperFunctions.capitalize(order.status.name),
              style: TextStyle(color: EasyRHelperFunctions.getOrderStatusColor(order.status))
            )
          )
        ),
        DataCell(Text('FCFA ${order.totalAmount.toStringAsFixed(0)}'))
      ]
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => DashboardController.instance.orderController.allItems.length;

  @override
  int get selectedRowCount => 0;
  
}