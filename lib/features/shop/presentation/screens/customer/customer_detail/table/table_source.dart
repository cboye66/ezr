import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';

class CustomerOrderRows extends DataTableSource {
  final controller = CustomerDetailController.instance;

  @override
  DataRow2? getRow(int index) {
    final order = controller.filteredCustomerOrders[index];
    final totalAmount = order.items.fold<double>(0, (prev, elt) => prev * elt.price);
    return DataRow2(
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Text(
            order.docId,
            style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
          )
        ),
        DataCell(Text(order.formattedOrderDate)),
        DataCell(Text('${order.items.length} Items')),
        DataCell(
          EasyRoundedContainer(
            radius: EasyRSizes.cardRadiusSm,
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.sm, horizontal: EasyRSizes.md),
            backgroundColor: EasyRHelperFunctions.getOrderStatusColor(order.status).withValues(alpha: 0.1),
            child: Text(
              order.status.name.capitalize.toString(),
              style: TextStyle(color: EasyRHelperFunctions.getOrderStatusColor(order.status))
            )
          )
        ),
        DataCell(Text('${order.currency} $totalAmount')),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredCustomerOrders.length;

  @override
  int get selectedRowCount => 0;
}