import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/user/user_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerRows extends DataTableSource {
  final controller = CustomerController.instance;

  @override
  DataRow? getRow(int index) {
    final customer = controller.filteredItems[index];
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
                image: customer.profilePicture ?? EasyRImages.defaultImage,
                imageType: customer.profilePicture != null ? ImageType.network : ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Expanded(
                child: Text(
                  customer.fullName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                )
              ),
            ],
          )
        ),
    
        DataCell(Text(customer.email)),
        DataCell(Text(customer.phoneNumber)),
        DataCell(Text(customer.createdAt == null ? '' : customer.formattedCreatedAt)),

        DataCell(
          EasyRTableActionButtons(
            onEditPressed: () => Get.toNamed(BaseRoutes.customerDetails, arguments: customer, parameters: {'q': customer.id!} ),
            onDeletePressed: () => controller.confirmDeleteItem(customer),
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