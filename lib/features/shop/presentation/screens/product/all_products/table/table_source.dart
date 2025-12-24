import 'package:data_table_2/data_table_2.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/table_action_icon_buttons.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProductsRows extends DataTableSource {

  @override
  DataRow? getRow(int index) {
    //final data = controller.filteredDataList[index];
    return DataRow2(
      onTap: () => print('Row $index tapped'),
      //selected: controller.selectedRows[index],
      //onSelectChanged: (value) => controller.selectedRows[index] = value ?? false,
      cells: [
        DataCell(
          Row(
            children: [
              const EasyRoundedImage(
                width: 50,
                height: 50,
                padding: EasyRSizes.xs,
                image: EasyRImages.defaultImage,
                imageType: ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems,),
              Flexible(
                child: Text('Product Title', 
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),
        const DataCell(Text('256')),
        DataCell(
          Row(
            children: [
              const EasyRoundedImage(
                width: 35,
                height: 35,
                padding: EasyRSizes.xs,
                image: EasyRImages.defaultImage,
                imageType: ImageType.asset,
                borderRadius: EasyRSizes.borderRadiusMd,
                backgroundColor: EasyRColors.primaryBackground,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems,),
              Flexible(
                child: Text('Nike', 
                  style: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.primary),
                  overflow: TextOverflow.ellipsis,
                ),
              )
            ],
          )
        ),
        const DataCell(Text('\$99.9')),
        DataCell(Text(DateFormat(r'''MMM dd, yyyy 'at' HH:mm:ss z''').format(DateTime.now()))), 
        DataCell(
          EasyRTableActionButtons(
            onEditPressed: () => {},// Get.toNamed(BaseRoutes.editProduct, arguments: ProductModel.empty()),
            onDeletePressed: () {},
          )
        )
      ]
    );
  }

  @override
  bool get isRowCountApproximate => false;
  
  @override
  int get rowCount => 100;//controller.filteredDataList.length;
  
  @override
  int get selectedRowCount => 0;  
}