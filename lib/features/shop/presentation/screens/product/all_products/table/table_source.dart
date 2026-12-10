import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';

class ProductsRows extends DataTableSource {
  final controller = ProductController.instance;

  @override
  DataRow2? getRow(int index) {
    final product = controller.filteredItems[index];
    return DataRow2(
      //onTap: () => print('Row $index tapped'),
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              EasyRoundedImage(
                width: 50,
                height: 50,
                padding: EasyRSizes.xs / 2,
                fit: BoxFit.cover,
                image: product.thumbnail.isNotEmpty ? product.thumbnail : EasyRImages.defaultImage,
                imageType: product.thumbnail.isNotEmpty ? ImageType.network : ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems,),
              Flexible(
                child: Text(product.title, 
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),
        DataCell(
          Row(
            children: [
              Text(controller.getProductStockTotal(product)),
              if (controller.isLowStock(product)) ...[
                const SizedBox(width: 6),
                Tooltip(
                  message: AppLocalizations.of(Get.context!)!.nFrontshop('lowStockWarning')
                      .replaceAll('#n', controller.getProductStockTotal(product)),
                  child: const Icon(Iconsax.warning_2, size: 16, color: Colors.orange),
                ),
              ],
            ],
          ),
        ),
        DataCell(Text(controller.getProductSoldQuantity(product))),
        DataCell(
          Row(
            children: [
              EasyRoundedImage(
                width: 35,
                height: 35,
                padding: EasyRSizes.xs / 2,
                fit: BoxFit.cover,
                image: product.brand != null ? product.brand!.image : EasyRImages.defaultImage,
                imageType: product.brand != null ? ImageType.network : ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems,),
              Flexible(
                child: Text('${product.brand?.name ?? ''} ', 
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),
        DataCell(Text('${product.currency} ${controller.getProductPrice(product)}')),
        DataCell(Text(DateFormat(r'''MMM dd, yyyy 'at' HH:mm:ss z''').format(product.createdAt!))), 
        DataCell(
          EasyRTableActionButtons(
            onEditPressed: () => Get.toNamed(BaseRoutes.editProduct, arguments: product),
            onDeletePressed: () => controller.confirmDeleteItem(product),
          )
        )
      ]
    );
  }

  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => controller.filteredItems.length;
  
  @override
  int get selectedRowCount => 0;  
}