import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart' hide DataCell, DataColumn, DataRow, DataTableSource;
import 'package:material_ui/material_ui.dart' show DataCell, DataTableSource;
import 'package:get/get.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyResponsiveTemplate(desktop: DashboardDesktopScreen(), tablet: DashboardDesktopScreen(), mobile: DashboardDesktopScreen());
  }
}

class DashboardDesktopScreen extends StatelessWidget {
  const DashboardDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardControllerOld controller = Get.put(DashboardControllerOld());
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(30),
        child: Center(
          child: Column(
            children: [
              TextFormField(
                controller: controller.searchTextController,
                onChanged: (value) {
                  controller.searchQuery(value);// Implement search logic here
                },
                decoration: const InputDecoration(
                  labelText: 'Search',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
             Obx(
                () {
                Visibility(visible: false, child: Text(controller.filteredDataList.length.toString()));
                  return EasyRPaginatedDataTable(
                    sortAscending: controller.sortAscending.value,
                    sortColumnIndex: controller.sortColumnIndex.value,
                    columns: [
                      DataColumn2(label: const Text("Column 1")),
                      //const DataColumn2(label: Text("Column 2")),
                      DataColumn2(label: const Text("Column 2"), onSort: ( columnIndex, ascending) => controller.sortByIdC1(columnIndex, ascending)),
                      DataColumn2(label: const Text("Column 3")),
                      //const DataColumn2(label: Text("Column 4")),
                      DataColumn2(label: const Text("Column 4"), onSort: (columnIndex, ascending) => controller.sortByIdC2(columnIndex, ascending)),
                    ],
                    source: MyData(),
                  );
                }
              ),
            ],
          )
        ) 
      ),
    );
  }
}

class EasyRPaginatedDataTable2 extends StatelessWidget {
  const EasyRPaginatedDataTable2({
    super.key,
    required this.controller,
  });

  final DashboardControllerOld controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox( height: 500,
      child: Theme(
        data: Theme.of(context).copyWith(cardTheme: const CardThemeData(color: Colors.white, elevation: 0)),
        child: PaginatedDataTable2(
          columnSpacing: 12,
          minWidth: 750,
          dividerThickness: 0,
          horizontalMargin: 12,
          dataRowHeight: 56,
          rowsPerPage: 10,
          headingTextStyle: Theme.of(context).textTheme.titleMedium,
          headingRowColor: WidgetStateProperty.resolveWith((states) => EasyRColors.primaryBackground),
          headingRowDecoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(EasyRSizes.borderRadiusMd),
              topRight: Radius.circular(EasyRSizes.borderRadiusMd),
            ),
            border: Border(
              bottom: BorderSide(
                color: EasyRColors.accent.withValues(alpha: 0.5),
                width: 1,
              ),
            ),
          ),
          showCheckboxColumn: true,
          //decoration: BoxDecoration(color: Colors.white, border: Border.all()),
        
          columns: [
            const DataColumn2(label: Text("Column 1")),
            //const DataColumn2(label: Text("Column 2")),
            DataColumn2(label: const Text("Column 2"), onSort: ( columnIndex, ascending) => controller.sortByIdC1(columnIndex, ascending)),
            const DataColumn2(label: Text("Column 3")),
            //const DataColumn2(label: Text("Column 4")),
            DataColumn2(label: const Text("Column 4"), onSort: (columnIndex, ascending) => controller.sortByIdC2(columnIndex, ascending)),
          ],
          onPageChanged: (value) {
            //print('Page changed to $value');
          },
          onRowsPerPageChanged: (value) {
            //print('Rows per page changed to $value');
          },
          renderEmptyRowsInTheEnd: false,
          showFirstLastButtons: true,
        
          sortAscending: controller.sortAscending.value,
          sortArrowAlwaysVisible: true,
          sortArrowIcon: Icons.arrow_downward,
          sortArrowBuilder: (ascending, sorted) => sorted ? Icon(
            ascending ? Icons.arrow_downward : Icons.arrow_upward,
            size: EasyRSizes.iconSm,
            color: EasyRColors.accent,
          ) : const Icon(Icons.unfold_more, size: EasyRSizes.iconSm, color: Colors.grey),
                    
          sortColumnIndex: controller.sortColumnIndex.value,
          
          source: MyData()
                    
        ),
      ),
    );
  }
}

class MyData extends DataTableSource {
  final DashboardControllerOld controller = Get.put(DashboardControllerOld());
  
  @override
  DataRow2? getRow(int index) {
    final data = controller.filteredDataList[index];
      return DataRow2(
        onTap: () {},
        selected: controller.selectedRows[index],
        onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
        cells: [
          DataCell(Text(data['column1'] ?? '')),
          DataCell(Text(data['column2'] ?? '')),
          DataCell(Text(data['column3'] ?? '')),
          DataCell(Text(data['column4'] ?? '')),
        ]
      );
  }

  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => controller.filteredDataList.length;
  
  @override
  int get selectedRowCount => 0;
}

class DashboardControllerOld extends GetxController {
  // Controller logic here
  var dataList = <Map<String, String>>[].obs;
  var filteredDataList = <Map<String, String>>[].obs;

  RxList<bool> selectedRows = <bool>[].obs;

  RxInt sortColumnIndex = 1.obs;
  RxBool sortAscending = true.obs;

  final searchTextController = TextEditingController();

  void sortByIdC1(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    sortAscending.value = ascending;

    filteredDataList.sort((a, b) {
      final aValue = a['column2'] ?? '';
      final bValue = b['column2'] ?? '';

      return ascending ? aValue.compareTo(bValue) : bValue.compareTo(aValue);
    });
  }

  void sortByIdC2(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    sortAscending.value = ascending;

    filteredDataList.sort((a, b) {
      final aValue = a['column2'] ?? '';
      final bValue = b['column2'] ?? '';

      return ascending ? aValue.compareTo(bValue) : bValue.compareTo(aValue);
    });
  }

  @override
  void onInit() {
    super.onInit();
    fetchDummyData();
  }

  void searchQuery(String query) {
    // Implement search logic here
    if (query.isEmpty) {
      fetchDummyData(); // Reset to original data if query is empty
    } else {
      final filteredData = dataList.where((data) {
        return data.values.any((value) => value.toLowerCase().contains(query.toLowerCase()));
      }).toList();
      filteredDataList.assignAll(filteredData);
    }
  }
  void fetchDummyData() {
    selectedRows.assignAll(List.generate(36, (index) => false));
    // Simulate fetching data
    dataList.addAll(
      List.generate(36, 
        (index) => {
        'column1': 'Data ${index + 1} - 1',
        'column2': 'Data ${index + 1} - 2',
        'column3': 'Data ${index + 1} - 3',
        'column4': 'Data ${index + 1} - 4',
        }
      )
    );
    filteredDataList.addAll(
      List.generate(36, 
        (index) => {
        'column1': 'Data ${index + 1} - 1',
        'column2': 'Data ${index + 1} - 2',
        'column3': 'Data ${index + 1} - 3',
        'column4': 'Data ${index + 1} - 4',
        }
      )
    );    
  }
}