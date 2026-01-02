import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryTable extends StatelessWidget {
  const CategoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
    controller.flipToRedrawObx = controller.flipToRedrawObx.value ? false.obs : true.obs;
    return Obx( 
      () {
        Text(controller.filteredItems.length.toString());
        Text(controller.selectedRows.length.toString());
        Text(controller.flipToRedrawObx.toString());
        return EasyRPaginatedDataTable(
        sortAscending: controller.sortAscending.value,
        sortColumnIndex: controller.sortColumnIndex.value,
        minWidth: 700,
        columns: [
          DataColumn2(label: const Text('Category Name'), onSort: (columnIndex, ascending) => controller.sortByName(columnIndex, ascending)),
          DataColumn2(label: const Text('Parent Category'), onSort: (columnIndex, ascending) => controller.sortByParentName(columnIndex, ascending)),
          const DataColumn2(label: Text('Featured')),
          const DataColumn2(label: Text('Date')),
          const DataColumn2(label: Text('Actions'), fixedWidth: 110),
        ],
        source: CategoryRows(),
      );
      }
    );
  }
}
