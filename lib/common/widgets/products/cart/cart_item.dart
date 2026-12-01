import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';

import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart' show EasyRHelperFunctions;
import '../../images/t_rounded_image.dart';
import '../../texts/brand_title_text_verified_icon.dart';
import '../../texts/product_title_text.dart';

class EasyRCartItem extends StatelessWidget {
  const EasyRCartItem({
    super.key, required this.cartItem,
  });

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        EasyRoundedImage(
          imageType: cartItem.image != null ? ImageType.network : ImageType.asset,
          image: cartItem.image ?? '',
          width: 60,
          height: 60,
          padding: EasyRSizes.xs / 2,
          fit: BoxFit.cover,
          backgroundColor: EasyRHelperFunctions.isDarkMode(context)
              ? EasyRColors.light
              : EasyRColors.darkGrey,
        ),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              cartItem.businessName != null && cartItem.businessName!.isNotEmpty
                  ? EasyRShopTitleWithVerifiedIcon(title: cartItem.businessName!)
                  : EasyRBrandTitleWithVerifiedIcon(title: cartItem.brandName ?? ''),
              EasyRProductTitleText(title: cartItem.title, maxLines: 1,),
          
              Text.rich(
                TextSpan(
                  children: (cartItem.selectedVariation ?? {}).entries.map(
                    (entry) => TextSpan(
                      children: [
                        TextSpan(
                          text: '${entry.key}: ',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextSpan(
                          text: '${entry.value}  ',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ]
                    ),
                  ).toList()
                )
              )
            ],
          ),
        )
      ],
    );
  }
}
