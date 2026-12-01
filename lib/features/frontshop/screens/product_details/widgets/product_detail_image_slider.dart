import 'package:cached_network_image/cached_network_image.dart';
import 'package:easyriz/common/widgets/products/favourite_icon/favourite_icon.dart';
import 'package:easyriz/features/frontshop/controllers/images_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/icons/t_circular_icon.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRProductImageSlider extends StatelessWidget {
  const EasyRProductImageSlider({
    super.key, required this.product,
  });

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    final controller = Get.put(ImagesController());
    final images = controller.getAllProductImages(product);
    return EasyRCurvedEdgesWidget(
      child: Container(
        color: dark ? EasyRColors.darkGrey : EasyRColors.light,
        padding: const EdgeInsets.only(bottom: 0),
    
        /// -- If [size.isFinite': is not true.in Stack] error occurred -> Read README.md file at [DESIGN ERRORS] # 1
        child: Stack(
          children: [
            SizedBox(
              height: 400,
              child: Padding(
                padding:
                    const EdgeInsets.all(EasyRSizes.productImageRadius * 2),
                child: Center(
                    child: Obx(
                      () { 
                        final image = controller.selectedProductImage.value;
                        return GestureDetector(
                          onTap: () => controller.showEnlargedImage(image),
                          child: CachedNetworkImage(
                            imageUrl: image, 
                            progressIndicatorBuilder: (_, __, downloadProgress) => CircularProgressIndicator(value: downloadProgress.progress, color: EasyRColors.primary)
                          ),
                        );
                    }
                  )
                ),
              ),
            ),
    
            /// slider
            Positioned(
              right: 0,
              bottom: 30,
              left: EasyRSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  itemCount: images.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: EasyRSizes.spaceBtwItems),
                  
                  itemBuilder: (_, index) => Obx(
                    () {
                      final imageSelected = controller.selectedProductImage.value == images[index];
                      return EasyRoundedImage(
                        width: 80,
                        onTap: () => controller.selectedProductImage.value = images[index],
                        backgroundColor:
                            dark ? EasyRColors.dark : EasyRColors.white,
                        border: Border.all(color: imageSelected ? EasyRColors.primary : Colors.transparent),
                        padding: EasyRSizes.xs / 2,
                        fit: BoxFit.cover,
                        image: images[index],
                        imageType: ImageType.network,
                      );
                    }
                  ),
                ),
              ),
            ),
    
            EasyRAppBar(
              showBackArrow: true,
              actions: [
                EasyRFavouriteIcon(productId: product.id!), //EasyRCircularIcon(icon: Iconsax.heart5, color: Colors.red)
              ],
            )
          ],
        ),
      ),
    );
  }
}
