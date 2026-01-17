import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/table/table_source.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductTable extends StatelessWidget {
  const ProductTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Obx(() {
      Visibility(
          visible: false,
          child: Text(controller.filteredItems.length.toString()));
      Visibility(
          visible: false,
          child: Text(controller.selectedRows.length.toString()));
      return EasyRPaginatedDataTable(
        columns: [
          DataColumn2(
            label:
                Text(AppLocalizations.of(context)!.nSideBarItems('products')),
            onSort: (columnIndex, ascending) =>
                controller.sortByName(columnIndex, ascending),
            fixedWidth: EasyRDeviceUtils.isDesktopScreen(context) ? 400 : 300,
          ),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nProducts('stock')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByStock(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nProducts('sold')),
              onSort: (columnIndex, ascending) =>
                  controller.sortBySoldItems(columnIndex, ascending)),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nBrands('name'))),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nProducts('price')),
              onSort: (columnIndex, ascending) =>
                  controller.sortByPrice(columnIndex, ascending)),
          DataColumn2(
              label:
                  Text(AppLocalizations.of(context)!.nProducts('productDate'))),
          DataColumn2(
              label: Text(AppLocalizations.of(context)!.nProducts('actions')),
              fixedWidth: 110),
        ],
        source: ProductsRows(),
        minWidth: 1000,
      );
    });
  }
}
