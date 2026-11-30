import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/table/table_source.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardOrderTable extends StatelessWidget {
  const DashboardOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          DataColumn2(label: Text(l10n.nOrders('number')), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
          DataColumn2(label: Text(l10n.date)),
          DataColumn2(label: Text(l10n.nOrders('items'))),
          DataColumn2(label: Text(l10n.nOrders('statusColumn')), fixedWidth: EasyRDeviceUtils.isMobileScreen(context) ? 120 : null),
          DataColumn2(label: Text(l10n.amount)),
        ],
        source: OrderRows(),
      );
      },
    );
  }
}