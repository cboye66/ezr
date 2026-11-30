import 'package:easyriz/common/widgets/data_table/paginated_data_table.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/table/table_source.dart';
import 'package:flutter/material.dart';
import 'package:data_table_2/data_table_2.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../controllers/banner/banner_controller.dart';

class BannersTable extends StatelessWidget {
  const BannersTable({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerController());
    return Obx(
      () {
        Text(controller.filteredItems.length.toString());
        Text(controller.selectedRows.length.toString());

        return EasyRPaginatedDataTable(
          minWidth: 700,
          tableHeight: 900,
          dataRowHeight: 110,
          sortAscending: controller.sortAscending.value,
          sortColumnIndex: controller.sortColumnIndex.value,
          columns: [
            DataColumn2(label: Text(AppLocalizations.of(context)!.nBanners('title'))),
            DataColumn2(label: Text(AppLocalizations.of(context)!.nBanners('url'))),
            DataColumn2(label: Text(AppLocalizations.of(context)!.nBanners('active'))),
            DataColumn2(label: Text(AppLocalizations.of(context)!.actions), fixedWidth: 110),
          ],
          source: BannersRows(),
        );
      }
    );
  }
}
