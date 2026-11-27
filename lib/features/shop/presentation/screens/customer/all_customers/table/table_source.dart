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

  Color _roleColor(UserRole role) => switch (role) {
        UserRole.admin  => EasyRColors.primary,
        UserRole.editor => Colors.orange,
        UserRole.viewer => EasyRColors.darkerGrey,
      };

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
                width: 40,
                height: 40,
                image: customer.profilePicture != null && customer.profilePicture!.isNotEmpty
                    ? customer.profilePicture!
                    : EasyRImages.defaultImage,
                imageType: customer.profilePicture != null && customer.profilePicture!.isNotEmpty
                    ? ImageType.network
                    : ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Expanded(
                child: Text(
                  customer.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(Get.context!).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),

        DataCell(Text(
          customer.email.isNotEmpty ? customer.email : '—',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        )),

        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: _roleColor(customer.userRole).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusSm),
              border: Border.all(color: _roleColor(customer.userRole).withValues(alpha: 0.4)),
            ),
            child: Text(
              customer.userRole.name,
              style: TextStyle(
                color: _roleColor(customer.userRole),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),

        DataCell(Text(
          customer.createdAt == null ? '—' : customer.formattedCreatedAt,
        )),

        DataCell(
          EasyRTableActionButtons(
            view: true,
            onViewPressed: () => Get.toNamed(
              BaseRoutes.customerDetails,
              arguments: customer,
              parameters: {'q': customer.id ?? ''},
            ),
            onEditPressed: () => controller.showRoleEditor(Get.context!, customer),
            onDeletePressed: () => controller.confirmDeleteItem(customer),
          ),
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
