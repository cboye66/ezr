import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/table/table_source.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandTable extends StatelessWidget {
  const BrandTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BrandController());
    return Obx(() {
      Text(controller.filteredItems.length.toString());
      Text(controller.selectedRows.length.toString());

      final lgTable = controller.filteredItems.any((element) =>
          element.brandCategories != null &&
          element.brandCategories!.length > 2);
      return EasyRPaginatedDataTable(
        minWidth: 700,
        dataRowHeight: lgTable ? 96 : 64,
        tableHeight: lgTable ? 96 * 12 : 760,
        columns: [
          DataColumn2(
            label: Text(AppLocalizations.of(context)!.nBrands('1')),
            onSort: (columnIndex, ascending) =>
                controller.sortByName(columnIndex, ascending),
            fixedWidth:
                EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 200,
          ),
          DataColumn2(
              label: Text(
                  AppLocalizations.of(context)!.nSideBarItems('categories'))),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.featured),
              fixedWidth:
                  EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 100),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nBrands('date')),
              fixedWidth:
                  EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 200),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nBrands('actions')),
              fixedWidth:
                  EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 110),
        ],
        source: BrandRows(),
        // You can customize other properties as needed
      );
    });
  }
}
