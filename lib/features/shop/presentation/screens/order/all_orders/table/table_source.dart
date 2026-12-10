import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';

class OrderRows extends DataTableSource {
  final controller = OrderController.instance;

  @override
  DataRow2? getRow(int index) {
    final order = controller.filteredItems[index];
    return DataRow2(
      onTap: () => Get.toNamed(BaseRoutes.orderDetails, arguments: order),
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Text(order.docId, 
            style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        DataCell(Text(order.formattedOrderDate)),
        DataCell(Text('${order.items.length} items')),
        DataCell(
          EasyRoundedContainer(
            padding: const EdgeInsets.symmetric(
              horizontal: EasyRSizes.md,
              vertical: EasyRSizes.xs,
            ),
            backgroundColor: EasyRHelperFunctions.getOrderStatusColor(order.status).withValues(alpha: 0.1),
            child: Text(
              order.status.name.capitalizeFirst!,
              style: TextStyle(
                color: EasyRHelperFunctions.getOrderStatusColor(order.status),
              ),
            ),
          )
        ),

        DataCell(Text('${order.currency} ${order.totalAmount.toStringAsFixed(0)}')),
        DataCell(
          EasyRTableActionButtons(
            view: true,
            edit: false,
            onViewPressed: () => Get.toNamed(BaseRoutes.orderDetails, arguments: order),
            //onDeletePressed: () => controller.confirmDeleteItem(order),
          )
        ),
      ]
    );
  }

  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => controller.filteredItems.length; // Example total rows
  
  @override
  int get selectedRowCount => controller.selectedRows.where((selected) => selected).length;  
}