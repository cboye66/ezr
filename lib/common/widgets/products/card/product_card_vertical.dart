import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/texts/product_price_text.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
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

class EasyRProductCardVertical extends StatelessWidget {
  const EasyRProductCardVertical({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller = FrontProductController.instance;
    final salePercentage = controller.calculateSalePercentage(product.price, product.salePrice);
    final dark = EasyRHelperFunctions.isDarkMode(context);

    return GestureDetector(
      //onTap: () => Get.to(const ProductDetailScreen()),
      onTap: () => Get.to(ProductDetailScreen(product: product), transition: Transition.zoom, duration: const Duration(milliseconds: 300)),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: dark ? EasyRColors.darkGrey : EasyRColors.white,
          borderRadius: BorderRadius.circular(EasyRSizes.productImageRadius),
          boxShadow: [EasyRShadowStyle.verticalProductShadow],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Thumbnail, Wishlist Button, Discount Tag
            EasyRoundedContainer(
              height: 220,
              width: 180,
              padding: const EdgeInsets.all(EasyRSizes.xs),
              backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
              child: Stack(
                children: [
                  /// Thumbnail Image
                  SizedBox.expand(
                    child: EasyRoundedImage(
                      image: product.thumbnail,
                      imageType: ImageType.network,
                      applyImageRadius: true,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),

                  /// Sale Tag
                  if(product.productType == ProductType.single.toString() && salePercentage != null && double.parse(salePercentage) > 0.99)
                    Positioned(
                      top: 12,
                      child: EasyRoundedContainer(
                        radius: EasyRSizes.sm,
                        backgroundColor: const Color.fromARGB(255, 176, 200, 18).withAlpha(120),
                        padding: const EdgeInsets.symmetric(
                            horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
                        child: Text('$salePercentage%',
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
            Padding(
              padding: const EdgeInsets.only(left: EasyRSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Product Title
                  Text(
                    product.title,
                    style: Theme.of(context).textTheme.labelLarge,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

                  /// Brand Name with Icon
                  Row(
                    children: [
                      const SizedBox(width: EasyRSizes.xs),
                      Flexible(
                        child: Text(
                          product.brand == null ? '' : product.brand!.name,
                          style: Theme.of(context).textTheme.labelMedium,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      const SizedBox(width: EasyRSizes.xs / 2),
                      const Icon(Icons.verified,
                          color: EasyRColors.primary, size: EasyRSizes.iconXs),
                    ],
                  ),
                  //Spacer(),
                  const SizedBox(height: EasyRSizes.xs * 0.3),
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
                              child: Text('584'),// EasyRProductPriceText(price: controller.getProductPrice(product)),
                            ),
                          ],
                        ),
                      ),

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
                          child: Icon(Icons.add, color: EasyRColors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
