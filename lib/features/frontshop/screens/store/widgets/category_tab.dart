import 'package:easyriz/common/widgets/brands/brand_showcase.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout_old.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical_old.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRCategoryTab extends StatelessWidget {
  const EasyRCategoryTab({
    super.key,
  });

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
              const EasyRBrandShowCase(images: [EasyRImages.defaultImage, EasyRImages.defaultImage, EasyRImages.defaultImage]),
              const EasyRBrandShowCase(images: [EasyRImages.defaultImage, EasyRImages.defaultImage, EasyRImages.defaultImage]),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              
              // Products
              EasyRAreaSectionHeading(title: 'You might like', onPressed: () {},),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
        
              EasyRGridLayoutOld(itemCount: 4, itemBuilder: (_, index) => const EasyRProductCardVerticalOld() ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
            ],
          ) 
        ),
      ]
    );
  }
}