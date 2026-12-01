import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/coupon/coupon_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/all_coupons/table/coupon_table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CouponTable extends StatefulWidget {
  const CouponTable({super.key});

  @override
  State<CouponTable> createState() => _CouponTableState();
}

class _CouponTableState extends State<CouponTable> {
  late final CouponTableSource _source;

  @override
  void initState() {
    super.initState();
    _source = CouponTableSource();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CouponController>();
    return Obx(() {
      controller.filteredItems.length;
      controller.selectedRows.length;
      controller.flipToRedrawObx.value;

      return EasyRPaginatedDataTable(
        minWidth: 700,
        columns: [
          DataColumn2(
            label: const Text('Code'),
            onSort: (ci, asc) => controller.sortByCode(ci, asc),
          ),
          const DataColumn2(label: Text('Type')),
          const DataColumn2(label: Text('Value')),
          const DataColumn2(label: Text('Uses')),
          const DataColumn2(label: Text('Expires')),
          const DataColumn2(label: Text('Active')),
          DataColumn2(label: const Text('Actions'), fixedWidth: 110),
        ],
        source: _source,
      );
    });
  }
}
