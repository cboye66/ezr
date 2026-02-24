import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/products/card/product_card_vertical.dart';
import 'package:easyriz/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/common/widgets/texts/product_title_text.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../features/frontshop/screens/product_details/product_detail.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../styles/shadows.dart';

class EasyRProductCardHorizontal extends StatelessWidget {
  const EasyRProductCardHorizontal({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = FrontProductController.instance;
    final salePercentage = controller.calculateSalePercentage(product.price, product.salePrice);
    final dark = EasyRHelperFunctions.isDarkMode(context);

    return GestureDetector(
      onTap: () => Get.to(ProductDetailScreen(product: product,)),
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
                  SizedBox(
                    height: 120,
                    width: 120,
                    child: EasyRoundedImage(
                      image: product.thumbnail,
                      imageType: ImageType.network,
                      applyImageRadius: true,
                    ),
                  ),

                  /// Sale Tag
                  if(salePercentage != null && double.parse(salePercentage) > 0.99)
                    Positioned(
                      top: 10,
                      child: EasyRoundedContainer(
                        radius: EasyRSizes.sm,
                        backgroundColor: const Color.fromARGB(255, 176, 200, 18).withAlpha(120),
                        padding: const EdgeInsets.symmetric(
                            horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
                        child: Text('$salePercentage% ',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.apply(color: EasyRColors.black)),
                      ),
                    ),


                  /// Favourite Icon Button
                  Positioned(
                    top: 0,
                    right: 0,
                    child: EasyRFavouriteIcon(productId: product.id!),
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Product Title
                        EasyRProductTitleText(title: product.title, smallSize: true,),

                        const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
                                      
                        /// Brand Name with Icon
                        EasyRBrandTitleWithVerifiedIcon(title: product.brand!.name),

                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Flexible(
                          child: Column(
                            children: [
                              if(product.productType == ProductType.single.toString() && product.salePrice > 0)
                                Padding(
                                  padding: const EdgeInsets.only(left: EasyRSizes.sm),
                                  child: Text(
                                    product.price.toString(),
                                    style: Theme.of(context).textTheme.labelMedium!.apply(decoration: TextDecoration.lineThrough),
                                  )
                                  //child: EasyRProductPriceText(price: controller.getProductPrice(product)),
                                ),
                              
                              Padding(
                                padding: const EdgeInsets.only(left: EasyRSizes.sm),
                                child: EasyRProductPriceText(price: controller.getProductPrice(product)),
                              ),
                            ],
                          ),
                        ),

                        /// Add to Cart Button
                        ProductCardAddToCartButton(product: product),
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
