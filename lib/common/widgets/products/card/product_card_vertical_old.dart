import 'package:easyriz/common/styles/shadows.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/texts/product_title_text_old.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRProductCardVerticalOld extends StatelessWidget {
  const EasyRProductCardVerticalOld({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(EasyRSizes.productImageRadius),
          color: dark ? EasyRColors.darkerGrey : EasyRColors.white,
        ),
        child: Column(
          children: [
            EasyRoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(EasyRSizes.sm),
              backgroundColor: dark ? EasyRColors.dark : EasyRColors.white,
              child: Stack(
                children: [
                  const EasyRoundedImage(imageType: ImageType.asset, image: EasyRImages.defaultImage, applyImageRadius: true,),
      
                  Positioned(
                    top: 12,
                    child: EasyRoundedContainer(
                      radius: EasyRSizes.sm,
                      backgroundColor: EasyRColors.secondary.withAlpha(80),
                      padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
                      child: Text('25%', style: Theme.of(context).textTheme.labelLarge!.apply(color: EasyRColors.black,)),
                    ),
                  ),
      
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: EasyRCircularIcon(icon: Iconsax.heart5, color: Colors.red),
                  )
                ],
              ),
            ),
      
            const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
            /// Details
            Padding(
              padding: const EdgeInsets.only(left: EasyRSizes.sm),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EasyRProductTitleTextOld(title: 'Green Nike Air Shoes', smallSize: true,),
                  const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                  Row(
                    children: [
                      Text('Nike', overflow: TextOverflow.ellipsis, maxLines: 1, style: Theme.of(context).textTheme.labelMedium),
                      const SizedBox(width: EasyRSizes.xs),
                      const Icon(Iconsax.verify5, color: EasyRColors.primary, size: EasyRSizes.iconXs),
                    ],
                  ),
      
                  // Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const EasyRProductPriceText(price: '30.99', isLarge: true),
                      Container(
                        decoration: const BoxDecoration(
                          color: EasyRColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(EasyRSizes.cardRadiusMd),
                            bottomRight: Radius.circular(EasyRSizes.productImageRadius),
                          )
                        ),
                        child: const SizedBox(
                          width: EasyRSizes.iconLg * 1.2,
                          height: EasyRSizes.iconLg * 1.2,
                          child: Center(child: Icon(Iconsax.add, color: EasyRColors.white))
                        ),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        )
      ),
    );
  }
}

class EasyRProductPriceText extends StatelessWidget {
  const EasyRProductPriceText({
    super.key, this.currencySign = '\$', required this.price, this.isLarge = false, this.lineThrough = false, this.maxLines = 1,
  });
  final String currencySign;
  final String price;
  final int maxLines;
  final bool isLarge;
  final bool lineThrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySign + price,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: isLarge ?
        Theme.of(context).textTheme.headlineMedium!.apply(decoration:  lineThrough ? TextDecoration.lineThrough : null) :
         Theme.of(context).textTheme.titleLarge!.apply(decoration: lineThrough ? TextDecoration.lineThrough : null)
    );
  }
}

