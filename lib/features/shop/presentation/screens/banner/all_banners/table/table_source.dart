import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../controllers/banner/banner_controller.dart';

class BannersRows extends DataTableSource {
  final controller = Get.put(BannerController());

  @override
  DataRow2? getRow(int index) {
    // Implementation for fetching banner data and creating DataRow
    final banner = controller.filteredItems[index];
    return DataRow2(
      selected: controller.selectedRows[index],
      onTap: () => Get.toNamed(BaseRoutes.editBanner, arguments: banner),
      onSelectChanged: (value) =>
          controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(EasyRoundedImage(
          width: 100,
          height: 50,
          padding: EasyRSizes.xs / 2,
          fit: BoxFit.cover,
          image: banner.imageUrl,
          imageType: ImageType.network,
          borderRadius: EasyRSizes.borderRadiusMd,
          backgroundColor: EasyRColors.primaryBackground,
        )),
        DataCell(Text(controller.formatRoute(banner.targetScreen))),
        DataCell(Icon(banner.active ? Iconsax.eye : Iconsax.eye_slash,
            color: EasyRColors.primary)),
        DataCell(EasyRTableActionButtons(
          onEditPressed: () =>
              Get.toNamed(BaseRoutes.editBanner, arguments: banner),
          onDeletePressed: () => controller.confirmDeleteItem(banner),
        ))
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => controller.filteredItems.length;

  @override
  int get selectedRowCount =>
      controller.selectedRows.where((selected) => selected).length;
}
