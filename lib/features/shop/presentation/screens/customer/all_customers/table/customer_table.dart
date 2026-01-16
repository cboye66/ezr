import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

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
              label: Text(AppLocalizations.of(context)!.nCustomers('1')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByName(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nCustomers('email'))),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nCustomers('phone'))),
          const DataColumn2(label: Text('Registered')),
          const DataColumn2(label: Text('Action'), fixedWidth: 110),
        ],
        source: CustomerRows(),
        // You can customize other properties as needed
      );
    });
  }
}
