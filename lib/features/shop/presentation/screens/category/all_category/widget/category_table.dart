import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/table/table_source.dart';
import 'package:flutter/material.dart';

class CategoryTable extends StatelessWidget {
  const CategoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRPaginatedDataTable(
      minWidth: 700,
      columns: const [
        DataColumn2(label: Text('Category Name')),
        DataColumn2(label: Text('Parent Category')),
        DataColumn2(label: Text('Featured')),
        DataColumn2(label: Text('Date')),
        DataColumn2(label: Text('Actions'), fixedWidth: 110),
      ],
      source: CategoryRows(),
    );
  }
}
