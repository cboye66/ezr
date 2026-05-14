import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRBrandCard extends StatelessWidget {
  const EasyRBrandCard({
    super.key, this.showBorder = true, this.onTap, required this.brand
  });

  final BrandModel brand;
  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final brandController =  FrontBrandController.instance;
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
                image: brand.image,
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
                  EasyRBrandTitleWithVerifiedIcon(title: brand.name, brandTextSize: TextSizes.large),
                  // Text(
                  //   '${brand.productsCount} products',
                  //   overflow: TextOverflow.ellipsis,
                  //   style: Theme.of(context).textTheme.labelMedium,
                  // ),
                  FutureBuilder(
                    future: brandController.getBrandProducts(brandName: brand.name),
                    builder: (context, snapshot) {
                      const loader = EasyRVerticalProductShimmer();
                      final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: loader);

                      if(widget != null) {
                        return Text('0 products', overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium);
                      }

                      final brandProducts = snapshot.data!.length;
                      //return EasyRSortableProducts(products: shopsProducts);
                      return Text('$brandProducts products', overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelMedium);                      
                    }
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