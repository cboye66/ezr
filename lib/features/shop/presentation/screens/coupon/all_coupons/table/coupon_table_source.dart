import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/features/shop/controllers/coupon/coupon_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';

class CouponTableSource extends DataTableSource {
  final controller = CouponController.instance;

  @override
  DataRow2? getRow(int index) {
    if (index >= controller.filteredItems.length) return null;
    final coupon = controller.filteredItems[index];

    final expires = coupon.expiresAt != null
        ? EasyRHelperFunctions.getFormattedDate(coupon.expiresAt!, format: 'dd/MM/yy')
        : '—';

    return DataRow2(
      selected: controller.selectedRows[index],
      onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(Text(coupon.code, style: const TextStyle(fontWeight: FontWeight.bold))),
        DataCell(Text(coupon.discountType == 'percentage' ? '%' : 'Fixed')),
        DataCell(Text(
          coupon.discountType == 'percentage'
              ? '${coupon.discountValue.toStringAsFixed(0)}%'
              : coupon.discountValue.toStringAsFixed(0),
        )),
        DataCell(Text(
          coupon.maxUses != null ? '${coupon.useCount}/${coupon.maxUses}' : '${coupon.useCount}',
        )),
        DataCell(Text(expires)),
        DataCell(Icon(
          coupon.isActive ? Icons.check_circle_outline : Icons.cancel_outlined,
          color: coupon.isActive ? Colors.green : Colors.red,
          size: 18,
        )),
        DataCell(EasyRTableActionButtons(
          onEditPressed: () => Get.toNamed(BaseRoutes.editCoupon, arguments: coupon),
          onDeletePressed: () => controller.confirmDeleteItem(coupon),
        )),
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
