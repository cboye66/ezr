import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/table/table_source.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardOrderTable extends StatelessWidget {
  const DashboardOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OrderController.instance;
    return Obx(
      () {
        Text(controller.filteredItems.length.toString());
        Text(controller.selectedRows.length.toString());

        return EasyRPaginatedDataTable(
        minWidth: 700,
        tableHeight: 500,
        dataRowHeight: EasyRSizes.xl * 1.2,
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        columns: [
          DataColumn2(label: const Text('Order ID'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
          const DataColumn2(label: Text('Date')),
          const DataColumn2(label: Text('# Items')),
          DataColumn2(label: const Text('Status'), fixedWidth: EasyRDeviceUtils.isMobileScreen(context) ? 120 : null),
          const DataColumn2(label: Text('Amount')),
        ], 
        source: OrderRows(),
      );
      },
    );
  }
}