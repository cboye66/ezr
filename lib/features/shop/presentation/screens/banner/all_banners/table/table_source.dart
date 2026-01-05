import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../../../utils/constants/image_strings.dart';
import '../../../../../models/banners/banner_model.dart';

class BannersRows extends DataTableSource {
  @override
  DataRow? getRow(int index) {
    // Implementation for fetching banner data and creating DataRow
    return DataRow2(
      cells: [
        const DataCell(EasyRoundedImage(
          width: 100,
          height: 50,
          image: EasyRImages.defaultImage,
          imageType: ImageType.asset,
          borderRadius: EasyRSizes.borderRadiusMd,
          backgroundColor: EasyRColors.primaryBackground,
        )),
        const DataCell(Text('Shop')),
        const DataCell(Icon(Iconsax.eye, color: EasyRColors.primary)),
        DataCell(EasyRTableActionButtons(
          onEditPressed: () => Get.toNamed(BaseRoutes.editBanner,
              arguments:
                  BannerModel(imageUrl: '', active: false, targetScreen: '')),
          onDeletePressed: () {},
        ))
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => 10; // Replace with actual row count

  @override
  int get selectedRowCount => 0;
}
