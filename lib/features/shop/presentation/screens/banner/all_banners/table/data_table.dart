import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:data_table_2/data_table_2.dart';

class BannersTable extends StatelessWidget {
  const BannersTable({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRPaginatedDataTable(
      minWidth: 700,
      tableHeight: 900,
      dataRowHeight: 110,
      columns: const [
        DataColumn2(label: Text('Banner Title')),
        DataColumn2(label: Text('Redirect Screen')),
        DataColumn2(label: Text('Active')),
        DataColumn2(label: Text('Actions'), fixedWidth: 100),
      ],
      source: BannersRows(),
    );
  }
}
