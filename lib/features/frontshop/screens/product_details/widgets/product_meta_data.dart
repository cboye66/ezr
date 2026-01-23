import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../common/widgets/texts/product_title_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRProductMetaData extends StatelessWidget {
  const EasyRProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            EasyRoundedContainer(
              radius: EasyRSizes.sm,
              backgroundColor: EasyRColors.secondary.withOpacity(0.8),
              padding: const EdgeInsets.symmetric(
                  horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
              child: Text(
                '25%',
                style: Theme.of(context).textTheme.labelLarge!.apply(
                      color: EasyRColors.black,
                    ),
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems),

            Text('\$250', style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough,)),
            const SizedBox(width: EasyRSizes.spaceBtwItems),
            const EasyRProductPriceText(price: '175', isLarge: true,),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems/ 1.5),

        const EasyRProductTitleText(title: 'Green Nike Sport Shoes',),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),

        Row(
          children: [
            const EasyRProductTitleText(title: 'Status'),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 1.5),
            Text('In Stock', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),

        Row(
          children: [
            EasyRCircularImage(
              image: EasyRImages.productImage1,
              width: 32,
              height: 32,
              overlayColor: dark ? EasyRColors.white : EasyRColors.black,
              ),
            const EasyRBrandTitleWithVerifiedIcon(title: 'Nike', brandTextSize: TextSizes.medium,),
          ],
        )
      ],
    );
  }
}
