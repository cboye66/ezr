import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/table/table_source.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerTable extends StatefulWidget {
  const CustomerTable({super.key});

  @override
  State<CustomerTable> createState() => _CustomerTableState();
}

class _CustomerTableState extends State<CustomerTable> {
  late final CustomerRows _source;

  @override
  void initState() {
    super.initState();
    _source = CustomerRows();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
            label: Text(l10n.nProfiles('uname')),
            onSort: (columnIndex, ascending) =>
                controller.sortByName(columnIndex, ascending),
          ),
          DataColumn2(label: Text(l10n.nCustomers('email'))),
          DataColumn2(label: Text(l10n.role), fixedWidth: 90),
          DataColumn2(label: Text(l10n.registered)),
          DataColumn2(label: Text(l10n.actions), fixedWidth: 60),
        ],
        source: _source,
      );
    });
  }
}
