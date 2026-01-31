import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRBrandShowCase extends StatelessWidget {
  const EasyRBrandShowCase({
    super.key, required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      showBorder: true,
      borderColor: EasyRColors.darkGrey,
      backgroundColor: Colors.transparent,
      padding: const EdgeInsets.all(EasyRSizes.md),
      margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
      child: Column(
        children: [
          EasyRBrandCard( brand: BrandModel.empty(),
            showBorder: false,
          ),
    
          Row(children: images.map((image) => brandTopProductImageWidget(context, image)).toList()),
    
        ],
      )
    );
  }

  Expanded brandTopProductImageWidget(BuildContext context, String image) {
    return Expanded(
              child: EasyRoundedContainer(
                height: 100, 
                backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.light,
                margin: const EdgeInsets.only(right: EasyRSizes.sm),
                padding: const EdgeInsets.all(EasyRSizes.md),
                child: Image(fit: BoxFit.contain, image: AssetImage(image))
              ),
            );
  }
}