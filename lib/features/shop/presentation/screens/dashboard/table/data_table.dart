import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/table/table_source.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class DashboardOrderTable extends StatelessWidget {
  const DashboardOrderTable({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRPaginatedDataTable(
      minWidth: 700,
      tableHeight: 500,
      dataRowHeight: EasyRSizes.xl * 1.2,
      columns: const [
        DataColumn2(label: Text('Order ID')),
        DataColumn2(label: Text('Date')),
        DataColumn2(label: Text('# Items')),
        DataColumn2(label: Text('Status')),
        DataColumn2(label: Text('Amount')),
      ], 
      source: OrderRows(),
    );
  }
}