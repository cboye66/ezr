import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRShopCard extends StatelessWidget {
  const EasyRShopCard({
    super.key, this.showBorder = true, this.onTap, required this.shop
  });

  final SettingsModel shop;
  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    //final brandController = Get.put(FrontBrandController());
    //final productsCount = await brandController.getBrandProducts(brandName: brand.name);
    
    return GestureDetector(
      onTap: onTap,
      child: EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: EasyRCircularImage(
                image: shop.businessLogo,
                imageType: ImageType.network,
                backgroundColor: Colors.transparent,
                overlayColor: null, //EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.white : EasyRColors.black,
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
            
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  EasyRBrandTitleWithVerifiedIcon(title: shop.businessName, brandTextSize: TextSizes.large),
                  Text(
                    '0 products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  )                              
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}