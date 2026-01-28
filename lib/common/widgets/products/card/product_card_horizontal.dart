import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/common/widgets/texts/product_title_text.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../features/frontshop/screens/product_details/product_detail.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../styles/shadows.dart';

class EasyRProductCardHorizontal extends StatelessWidget {
  const EasyRProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: () => Get.to(ProductDetailScreen(product: ProductModel.empty(),)),
      child: Container(
        width: 300,
        //padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: dark ? EasyRColors.darkGrey : EasyRColors.lightContainer,
          borderRadius: BorderRadius.circular(EasyRSizes.productImageRadius),
          boxShadow: [EasyRShadowStyle.verticalProductShadow],
        ),

        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Thumbnail, Wishlist Button, Discount Tag
            EasyRoundedContainer(
              height: 120,
              //width: 180,
              padding: const EdgeInsets.all(EasyRSizes.xs),
              backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
              child: Stack(
                children: [
                  /// Thumbnail Image
                  const SizedBox(
                    height: 120,
                    width: 120,
                    child: EasyRoundedImage(
                      image: EasyRImages.productImage1,
                      imageType: ImageType.asset,
                      applyImageRadius: true,
                    ),
                  ),

                  /// Sale Tag
                  Positioned(
                    top: 10,
                    child: EasyRoundedContainer(
                      radius: EasyRSizes.sm,
                      backgroundColor: const Color.fromARGB(255, 176, 200, 18).withAlpha(120),
                      padding: const EdgeInsets.symmetric(
                          horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
                      child: Text('25%',
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.apply(color: EasyRColors.black)),
                    ),
                  ),

                  /// Favourite Icon Button
                  const Positioned(
                    top: 0,
                    right: 0,
                    child: EasyRCircularIcon(
                      icon: Icons.favorite_border,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

            /// Details
            SizedBox(
              width: 172,
              child: Padding(
                padding: const EdgeInsets.only(top: EasyRSizes.sm, left: EasyRSizes.sm),
                child: Column(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Product Title
                        EasyRProductTitleText(title: 'Green Nike Air Shoes', smallSize: true,),

                        SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                                      
                        /// Brand Name with Icon
                        EasyRBrandTitleWithVerifiedIcon(title: 'Nike'),

                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Flexible(child: EasyRProductPriceText(price: '35.15', isLarge: true,)),
                        //const Spacer(),          
                        /// Add to Cart Button
                        Container(
                          decoration: const BoxDecoration(
                            color: EasyRColors.dark,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(EasyRSizes.cardRadiusMd),
                              bottomRight:
                                  Radius.circular(EasyRSizes.productImageRadius),
                            ),
                          ),
                          child: const SizedBox(
                            width: EasyRSizes.iconLg * 1.2,
                            height: EasyRSizes.iconLg * 1.2,
                            child: Center(child: Icon(Icons.add, color: EasyRColors.white)),
                          ),
                        ),
                      ],
                    ),                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
