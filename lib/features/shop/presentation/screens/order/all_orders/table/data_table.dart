import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/order/order_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/table/table_source.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class OrderTable extends StatelessWidget {
  const OrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderController());
    return Obx(() {
      Visibility(
          visible: false,
          child: Text(controller.filteredItems.length.toString()));
      Visibility(
          visible: false,
          child: Text(controller.selectedRows.length.toString()));
      return EasyRPaginatedDataTable(
        minWidth: 700,
        columns: [
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nOrders('number')),
              onSort: (columnIndex, ascending) =>
                  controller.sortById(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nOrders('orderDate')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByDate(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nOrders('items')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByDate(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nOrders('orderStatus')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByStatus(columnIndex, ascending),
              fixedWidth:
                  EasyRDeviceUtils.isMobileScreen(context) ? 140 : null),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.amount),
              onSort: (columnIndex, ascending) =>
                  controller.sortByAmount(columnIndex, ascending)),
          DataColumn2(label: Text(AppLocalizations.of(context)!.actions), fixedWidth: 110),
        ],
        source: OrderRows(),
      );
    });
  }
}
