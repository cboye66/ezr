import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

import '../../../../../common/widgets/products/cart/add_remove_button.dart';
import '../../../../../common/widgets/products/cart/cart_item.dart';
import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRCartItems extends StatelessWidget {
  const EasyRCartItems({super.key, this.showAddRemoveButton = true});

  final bool showAddRemoveButton;

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    
    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        separatorBuilder: (_, __) =>
            const SizedBox(height: EasyRSizes.spaceBtwSections),
        itemCount: cartController.cartItems.length,
        itemBuilder: (_, index) => Obx(
          () { 
            final item = cartController.cartItems[index];
            return Column(
              children: [
                EasyRCartItem(cartItem: item),
                if (showAddRemoveButton == true)
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                if (showAddRemoveButton == true)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 70),
                          EasyRProductQuantityWithRemoveButton(quantity: item.quantity, add: () => cartController.addOneToCart(item), remove: () => cartController.removeOneFromCart(item)),
                        ],
                      ),
                      EasyRProductPriceText(price: (item.price * item.quantity).toStringAsFixed(0)),
                    ],
                  )
                  
              ],
            );
          }
        ),
      ),
    );
  }
}
