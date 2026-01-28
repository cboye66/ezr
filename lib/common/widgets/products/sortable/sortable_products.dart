import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRSortableProducts extends StatelessWidget {
  const EasyRSortableProducts({ super.key});

  @override
  Widget build(BuildContext context) {
    final bool dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        DropdownButtonFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.sort),
          ),
          dropdownColor: dark ? EasyRColors.darkerGrey : EasyRColors.lightContainer,
          items: ['Name', 'Higher Price', 'Lower Price', 'Sale', 'Newest', 'Popularity']
            .map((option) => DropdownMenuItem(value: option, child: Text(option))).toList(),
          onChanged: (value) {},
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections,),
    
        EasyRGridLayout(
          itemCount: 8, 
          itemBuilder: (_, index) => EasyRProductCardVertical(product: ProductModel.empty(),)
        )
      ],
    );
  }
}