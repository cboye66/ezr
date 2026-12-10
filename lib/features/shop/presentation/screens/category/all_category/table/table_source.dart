import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CategoryRows extends DataTableSource {
  final controller = CategoryController.instance;

  @override
  DataRow2? getRow(int index) {
    final category = controller.filteredItems[index];
    final parentCategory = controller.allItems.firstWhereOrNull((item) => item.id == category.parentId);
    return DataRow2(
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
      DataCell(Row(
        children: [
          EasyRoundedImage(
            width: 50,
            height: 50,
            padding: EasyRSizes.xs / 2,
            fit: BoxFit.cover,
            image:  category.image.isNotEmpty ? category.image : EasyRImages.defaultImage,
            imageType: category.image.isNotEmpty ? ImageType.network : ImageType.asset,
            borderRadius: EasyRSizes.borderRadiusMd,
            backgroundColor: EasyRColors.primaryBackground,
          ),
          const SizedBox(width: EasyRSizes.spaceBtwItems),
          Expanded(
            child: Text(
              category.name,
              style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.textPrimary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            )
          ),
        ],
      )),
      DataCell (
        Obx(
          () { 
            Text(controller.flipToRedrawObx.toString()); 
            return Text(parentCategory != null ? parentCategory.name : ''); 
          }
        )
      ),
      DataCell (
        Obx(
          () { 
            Text(controller.flipToRedrawObx.toString()); 
            return category.isFeatured ? const Icon(Iconsax.heart5, color: EasyRColors.primary) 
            : const Icon(Iconsax.heart);
          }
        )
      ),
      DataCell (Text(category.createdAt == null ? '' : category.formattedCreatedAt)),
      DataCell(EasyRTableActionButtons(
        onEditPressed: () => Get.toNamed(BaseRoutes.editCategory, arguments: category),
        onDeletePressed: () => controller.confirmDeleteItem(category),
      )),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount => 0;
}
