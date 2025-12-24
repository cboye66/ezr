import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/table/table_source.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class ProductTable extends StatelessWidget {
  const ProductTable({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRPaginatedDataTable(
      columns: [
        DataColumn2(
          label: const Text('Products'),
          fixedWidth: EasyRDeviceUtils.isDesktopScreen(context) ? 400 : 300,
        ),
        const DataColumn2(label: Text('Stock')),
        const DataColumn2(label: Text('Brand')),
        const DataColumn2(label: Text('Price')),
        const DataColumn2(label: Text('Date')),
        const DataColumn2(label: Text('Action'), fixedWidth: 110),
      ], 
      source: ProductsRows(),
      minWidth: 1000,
    );
  }
}