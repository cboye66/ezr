import 'package:flutter/material.dart';

import '../../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRCartItems extends StatelessWidget {
  const EasyRCartItems({super.key, this.showAddRemoveButton = true});

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (_, __) =>
          const SizedBox(height: EasyRSizes.spaceBtwSections),
      itemCount: 2,
      itemBuilder: (_, index) => Column(
        children: [
          const EasyRCartItem(),
          if (showAddRemoveButton == true)
            const SizedBox(height: EasyRSizes.spaceBtwItems),
          if (showAddRemoveButton == true)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(width: 70),
                    EasyRProductQuantityWithRemoveButton(),
                  ],
                ),
                EasyRProductPriceText(price: '256')
              ],
            )
        ],
      ),
    );
  }
}
