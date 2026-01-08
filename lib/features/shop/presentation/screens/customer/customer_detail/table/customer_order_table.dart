import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/table/table_source.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerOrderTable extends StatelessWidget {
  const CustomerOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerDetailController());
    return Obx(
      () {
        Visibility(visible: false, child: Text(controller.filteredCustomerOrders.length.toString()));
        Visibility(visible: false, child: Text(controller.selectedRows.length.toString()));

        return EasyRPaginatedDataTable(
          minWidth: 550,
          tableHeight: controller.filteredCustomerOrders.length < 10 ? controller.filteredCustomerOrders.length * (1.5 * kMinInteractiveDimension) : 15 * kMinInteractiveDimension,
          dataRowHeight: kMinInteractiveDimension,
          sortColumnIndex: controller.sortColumnIndex.value,
          sortAscending: controller.sortAscending.value,
          columns: [
            DataColumn2(label: const Text('Order ID'), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
            const DataColumn2(label: Text('Date')),
            const DataColumn2(label: Text('Items')),
            DataColumn2(label: const Text('Status'), fixedWidth: EasyRDeviceUtils.isMobileScreen(context) ? 120: null),
            const DataColumn2(label: Text('Amount'), numeric: true),
          ], 
          source: CustomerOrderRows(),
          // You can customize other properties as needed
        );
      }
    );
  }
}