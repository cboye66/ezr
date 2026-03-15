import 'package:cached_network_image/cached_network_image.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/shimmers/shimmer.dart';
import 'package:easyriz/common/widgets/shops/shop_card.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/shops_products.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EasyRShopShowCase extends StatelessWidget {
  const EasyRShopShowCase({
    super.key, required this.images, required this.shop,
  });

  final SettingsModel shop;
  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => ShopsProducts(shop: shop)),
      child: EasyRoundedContainer(
        showBorder: true,
        borderColor: EasyRColors.darkGrey,
        backgroundColor: Colors.transparent,
        padding: const EdgeInsets.all(EasyRSizes.md),
        margin: const EdgeInsets.only(bottom: EasyRSizes.spaceBtwItems),
        child: Column(
          children: [
            EasyRShopCard( shop: shop,
              showBorder: false,
            ),
      
            Row(children: images.map((image) => shopTopProductImageWidget(context, image)).toList()),
      
          ],
        )
      ),
    );
  }

  Expanded shopTopProductImageWidget(BuildContext context, String image) {
    return Expanded(
              child: EasyRoundedContainer(
                height: 100, 
                backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.darkGrey : EasyRColors.light,
                margin: const EdgeInsets.only(right: EasyRSizes.sm),
                padding: const EdgeInsets.all(EasyRSizes.md),
                child: CachedNetworkImage(
                  fit: BoxFit.contain,
                  imageUrl: image,
                  progressIndicatorBuilder: (context, url, downloadProgress) =>  const EasyRShimmerEffect(width: 100, height: 100),
                  errorWidget: (context, url, error) =>  const Icon(Icons.error, color: EasyRColors.error,),
                ),
                //child: Image(fit: BoxFit.contain, image: AssetImage(image))
              ),
            );
  }
}