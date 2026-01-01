import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class BrandRows extends DataTableSource {
  @override
  DataRow? getRow(int index) {
    //final data = controller.filteredDataList[index];
    return DataRow2(
      onTap: () => print('Row $index tapped'),
      //selected: controller.selectedRows[index],
      //onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              const EasyRoundedImage(
                width: 50,
                height: 50,
                image: EasyRImages.defaultImage,
                imageType: ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Expanded(
                child: Text(
                  'Adidas',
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
              child: Wrap(
                spacing: EasyRSizes.xs,
                direction: EasyRDeviceUtils.isMobileScreen(Get.context!) ? Axis.vertical : Axis.horizontal,
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: EasyRDeviceUtils.isMobileScreen(Get.context!) ? 0 : EasyRSizes.xs),
                    child: const Chip(
                      backgroundColor: EasyRColors.softGrey,
                      label: Text('Shoes',),
                      padding: EdgeInsets.all(EasyRSizes.xs),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: EasyRDeviceUtils.isMobileScreen(Get.context!) ? 0 : EasyRSizes.xs),
                    child: const Chip(
                      backgroundColor: EasyRColors.softGrey,
                      label: Text('TackSuits',),
                      padding: EdgeInsets.all(EasyRSizes.xs),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(bottom: EasyRDeviceUtils.isMobileScreen(Get.context!) ? 0 : EasyRSizes.xs),
                    child: const Chip(
                      backgroundColor: EasyRColors.softGrey,
                      label: Text('Joggers',),
                      padding: EdgeInsets.all(EasyRSizes.xs),
                    ),
                  ),                  
                ],
              ),
            ),
          )
        ),
        
        const DataCell(Icon(Iconsax.heart5, color: EasyRColors.primary)),
        DataCell(Text(DateTime.now().toString())),
        DataCell(
          EasyRTableActionButtons(
            onEditPressed: () => Get.toNamed(BaseRoutes.editBrand, arguments: ''),
            onDeletePressed: () {},
          )
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 20;

  @override
  int get selectedRowCount => 0;
}