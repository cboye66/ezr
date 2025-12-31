import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/data_table.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CategoryRows extends DataTableSource {
  @override
  DataRow? getRow(int index) {
    // Implement your logic to fetch data and create DataRow
    // For example purposes, returning a dummy row
    return DataRow2(cells: [
      DataCell(Row(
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
            'Name',
            style: Theme.of(Get.context!)
                .textTheme
                .bodyLarge!
                .apply(color: EasyRColors.textPrimary),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          )),
        ],
      )),
      DataCell(Text('Parent')),
      DataCell(Icon(Iconsax.heart5, color: EasyRColors.primary)),
      DataCell(Text(DateTime.now().toString())),
      DataCell(EasyRTableActionButtons(
        onEditPressed: () => Get.toNamed(BaseRoutes.editCategory),
        onDeletePressed: () {},
      )),
    ]);
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 5; // Example total rows

  @override
  int get selectedRowCount => 0;
}
