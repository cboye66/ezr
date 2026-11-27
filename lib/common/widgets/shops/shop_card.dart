import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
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
    final shopController = FrontShopController.instance;
    
    return GestureDetector(
      onTap: onTap,
      child: EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        // child: Column(
        //   mainAxisSize: MainAxisSize.max,
        //   children: [
        child: Row(
              //mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: EasyRCircularImage(
                    image: shop.businessLogo,
                    imageType: ImageType.network,
                    backgroundColor: Colors.transparent,
                    overlayColor: null, //EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.white : EasyRColors.black,
                  ),
                ),
                const SizedBox(width: EasyRSizes.spaceBtwItems / 4),
                
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      EasyRShopTitleWithVerifiedIcon(title: shop.businessName, shopTextSize: TextSizes.medium),
                      // Text(
                      //   '0 products',
                      //   overflow: TextOverflow.ellipsis,
                      //   style: Theme.of(context).textTheme.labelMedium,
                      // ),
                      FutureBuilder(
                        future: shopController.getShopProducts(shopOwner: shop.userId),
                        builder: (context, snapshot) {
                          const loader = EasyRVerticalProductShimmer();
                          final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);
            
                          if(widget != null) {
                            return Text('0 products', overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium);
                          }
            
                          final shopsProducts = snapshot.data!.length;
                          //return EasyRSortableProducts(products: shopsProducts);
                          return Text('$shopsProducts products', overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium);                      
                        }
                      )                                                
                    ],
                  ),
                )
              ],
            ),
            //const SizedBox(height: EasyRSizes.spaceBtwItems / 6),
            //EasyRShopTitleWithVerifiedIcon(title: shop.businessName, shopTextSize: TextSizes.medium),
        //   ],
        // ),
      ),
    );
  }
}