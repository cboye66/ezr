import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart' show EasyRHelperFunctions;
import '../../images/t_rounded_image.dart';
import '../../texts/brand_title_text_verified_icon.dart';
import '../../texts/product_title_text.dart';

class EasyRCartItem extends StatelessWidget {
  const EasyRCartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        EasyRoundedImage(
          imageType: ImageType.asset,
          image: EasyRImages.productImage1,
          width: 60,
          height: 60,
          padding: EasyRSizes.sm,
          backgroundColor: EasyRHelperFunctions.isDarkMode(context)
              ? EasyRColors.light
              : EasyRColors.darkGrey,
        ),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBrandTitleWithVerifiedIcon(title: 'Nike',),
              const EasyRProductTitleText(title: 'Green Sports Shoes', maxLines: 1,),
          
              Text.rich(TextSpan(
                children: [
                  TextSpan(
                    text: 'Color',
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                  TextSpan(
                    text: 'Green',
                    style: Theme.of(context).textTheme.bodyLarge
                  ),
                  TextSpan(
                    text: 'Size',
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                  TextSpan(
                    text: 'UK 08',
                    style: Theme.of(context).textTheme.bodyLarge
                  ),
                ]
              ))
            ],
          ),
        )
      ],
    );
  }
}
