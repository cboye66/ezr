import 'package:cached_network_image/cached_network_image.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops_products.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EasyRBrandShowCase extends StatelessWidget {
  const EasyRBrandShowCase({
    super.key, required this.images, required this.brand,
  });

  final BrandModel brand;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => BrandsShopsProducts(brand: brand)),
      child: EasyRoundedContainer(
        showBorder: true,
        borderColor: EasyRColors.darkGrey,
        backgroundColor: Colors.transparent,
        padding: const EdgeInsets.all(EasyRSizes.md),
        margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
        child: Column(
          children: [
            EasyRBrandCard( brand: brand,
              showBorder: false,
            ),
      
            Row(children: images.map((image) => brandTopProductImageWidget(context, image)).toList()),
      
          ],
        )
      ),
    );
  }

  Expanded brandTopProductImageWidget(BuildContext context, String image) {
    return Expanded(
              child: EasyRoundedContainer(
                height: 100, 
                backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.light,
                margin: const EdgeInsets.only(right: EasyRSizes.sm),
                padding: const EdgeInsets.all(EasyRSizes.xs),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(EasyRSizes.cardRadiusLg),
                  child: CachedNetworkImage(
                    fit: BoxFit.contain,
                    imageUrl: image,
                    progressIndicatorBuilder: (context, url, downloadProgress) =>  const EasyRShimmerEffect(width: 100, height: 100),
                    errorWidget: (context, url, error) =>  const Icon(Icons.error, color: EasyRColors.error,),
                  ),
                ),
                //child: Image(fit: BoxFit.contain, image: AssetImage(image))
              ),
            );
  }
}