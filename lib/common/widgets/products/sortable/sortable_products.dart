import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/features/frontshop/controllers/all_product_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_products/all_products.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRSortableProducts extends StatelessWidget {
  const EasyRSortableProducts({ super.key, required this.products});

  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AllProductsController());
    controller.assignProducts(products);
    final bool dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        DropdownButtonFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.sort),
          ),
          initialValue: controller.selectedSortOption.value,
          dropdownColor: dark ? EasyRColors.darkerGrey : EasyRColors.lightContainer,
          items: ['Name', 'Higher Price', 'Lower Price', 'Sale', 'Newest', 'Popularity']
            .map((option) => DropdownMenuItem(value: option, child: Text(option))).toList(),
          onChanged: (value) {
            controller.sortProducts(value.toString());
          },
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections,),
    
        Obx(
          () => EasyRGridLayout(
            itemCount: controller.products.length, 
            itemBuilder: (_, index) => EasyRProductCardVertical(product: controller.products[index])
          ),
        )
      ],
    );
  }
}