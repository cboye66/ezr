import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/user/user_detail_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/customer_detail/table/table_source.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerOrderTable extends StatelessWidget {
  const CustomerOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
            DataColumn2(label: Text(l10n.nOrders('number')), onSort: (columnIndex, ascending) => controller.sortById(columnIndex, ascending)),
            DataColumn2(label: Text(l10n.date)),
            DataColumn2(label: Text(l10n.nOrders('items'))),
            DataColumn2(label: Text(l10n.nOrders('statusColumn')), fixedWidth: EasyRDeviceUtils.isMobileScreen(context) ? 120: null),
            DataColumn2(label: Text(l10n.amount), numeric: true),
          ],
          source: CustomerOrderRows(),
        );
      }
    );
  }
}