import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerTable extends StatelessWidget {
  const CustomerTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerController());
    return Obx(() {
      Visibility(
          visible: false,
          child: Text(controller.filteredItems.length.toString()));
      Visibility(
          visible: false,
          child: Text(controller.selectedRows.length.toString()));

      return EasyRPaginatedDataTable(
        minWidth: 700,
        sortColumnIndex: controller.sortColumnIndex.value,
        sortAscending: controller.sortAscending.value,
        columns: [
          DataColumn2(
            label: const Text('Username'),
            onSort: (columnIndex, ascending) =>
                controller.sortByName(columnIndex, ascending),
          ),
          const DataColumn2(label: Text('Email')),
          const DataColumn2(label: Text('Role'), fixedWidth: 90),
          const DataColumn2(label: Text('Registered')),
          const DataColumn2(label: Text('Actions'), fixedWidth: 115),
        ],
        source: CustomerRows(),
      );
    });
  }
}
