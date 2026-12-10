import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BrandRows extends DataTableSource {
  final controller = BrandController.instance;

  @override
  DataRow2? getRow(int index) {
    final brand = controller.filteredItems[index];

    return DataRow2(
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              EasyRoundedImage(
                width: 50,
                height: 50,
                image: brand.image.isNotEmpty ? brand.image : EasyRImages.defaultImage,
                imageType: brand.image.isNotEmpty ? ImageType.network : ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Expanded(
                child: Text(
                  brand.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                )
              ),
            ],
          )
        ),
        DataCell( 
          Padding(
            padding: const EdgeInsets.symmetric(vertical: EasyRSizes.sm),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Obx(
                () {
                  Text(controller.flipToRedrawObx.toString());
                  return Wrap(

                  spacing: EasyRSizes.xs,
                  direction: EasyRDeviceUtils.isMobileScreen(Get.context!) ? Axis.vertical : Axis.horizontal,
                  children: brand.brandCategories != null ? brand.brandCategories!.map((e) => 
                    Padding(
                      padding: EdgeInsets.only(bottom: EasyRDeviceUtils.isMobileScreen(Get.context!) ? 0 : EasyRSizes.xs),
                      child: Chip(
                        backgroundColor: EasyRColors.softGrey,
                        label: Text(e.name),
                        padding: const EdgeInsets.all(EasyRSizes.xs),
                      ),
                    ),
                  ).toList() : [ const SizedBox()]
                );}
              ),
            ),
          )
        ),
        
        //const DataCell(Icon(Iconsax.heart5, color: EasyRColors.primary)),
        DataCell (
          Obx(
            () { 
              Text(controller.flipToRedrawObx.toString()); 
              return brand.isFeatured ? const Icon(Iconsax.heart5, color: EasyRColors.primary) 
              : const Icon(Iconsax.heart);
            }
          )
        ),        
        DataCell(Text(brand.createdAt == null ? '' : brand.formattedCreatedAt)),

        DataCell(
          EasyRTableActionButtons(
            onEditPressed: () => Get.toNamed(BaseRoutes.editBrand, arguments: brand),
            onDeletePressed: () => controller.confirmDeleteItem(brand),
          )
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount => 0;
}