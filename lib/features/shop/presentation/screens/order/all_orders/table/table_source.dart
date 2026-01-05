import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/features/shop/controllers/dashboard/dashboard_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OrderRows extends DataTableSource {

  @override
  DataRow? getRow(int index) {
    //final data = controller.filteredDataList[index];
    //final order = DashboardController.orders[index]; //
    final order = OrderModel(id: 'id', status: OrderStatus.pending, totalAmount: 99.9, orderDate: DateTime.now(), items: []);
    return DataRow2(
      onTap: () => Get.toNamed(BaseRoutes.orderDetails, arguments: order),
      selected: false, // controller.selectedRows[index],
      onSelectChanged: (value) {}, // => controller.selectedRows[index] = value ?? false
      cells: [
        DataCell(
          Text(order.id, 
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

        DataCell(Text('\$${order.totalAmount.toStringAsFixed(2)}')),
        DataCell(
          EasyRTableActionButtons(
            view: true,
            edit: false,
            onViewPressed: () => Get.toNamed(BaseRoutes.orderDetails, arguments: order, parameters: {'id': order.id}),
            onDeletePressed: () {},
          )
        ),
      ]
    );
  }

  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => DashboardController.orders.length; // Example total rows
  
  @override
  int get selectedRowCount => 0;  
}