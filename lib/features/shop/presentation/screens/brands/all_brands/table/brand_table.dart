import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/table/table_source.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandTable extends StatelessWidget {
  const BrandTable({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRPaginatedDataTable(
      minWidth: 700,
      dataRowHeight: 64,
      tableHeight: 760,
      columns: [
        DataColumn2(
          label: const Text('Brand'),
          fixedWidth: EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 200,
        ),
        const DataColumn2(label: const Text('Categories')),
        DataColumn2(label: const Text('Featured'), fixedWidth: EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 100),
        DataColumn2(label: const Text('Date'), fixedWidth: EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 200),
        DataColumn2(label: const Text('Action'), fixedWidth: EasyRDeviceUtils.isMobileScreen(Get.context!) ? null : 110),
      ], 
      source: BrandRows(),
      // You can customize other properties as needed
    );
  }
}