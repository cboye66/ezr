import 'package:easyriz/common/widgets/brands/brand_showcase.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRCategoryTab extends StatelessWidget {
  const EasyRCategoryTab({
    super.key, required this.category,
  });

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              const EasyRBrandShowCase(images: [EasyRImages.productImage1, EasyRImages.productImage1, EasyRImages.productImage1]),
              const EasyRBrandShowCase(images: [EasyRImages.productImage1, EasyRImages.productImage1, EasyRImages.productImage1]),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              
              // Products
              EasyRAreaSectionHeading(title: 'You might like', onPressed: () {},),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
        
              EasyRGridLayout(itemCount: 4, itemBuilder: (_, index) => EasyRProductCardVertical(product: ProductModel.empty(),)),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
            ],
          ) 
        ),
      ]
    );
  }
}