import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRBottomAddToCart extends StatelessWidget {
  const EasyRBottomAddToCart({super.key, required this.product});

  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    controller.updateAlreadyAddedProductCount(product);
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(
          vertical: EasyRSizes.defaultSpace / 2,
          horizontal: EasyRSizes.defaultSpace),
      decoration: BoxDecoration(
        color: dark ? EasyRColors.darkerGrey : EasyRColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(EasyRSizes.md),
          topRight: Radius.circular(EasyRSizes.md),
        ),
      ),
      child: Obx(
        () => Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                EasyRCircularIcon(
                  icon: Iconsax.minus,
                  backgroundColor: EasyRColors.darkGrey,
                  width: 40,
                  height: 40,
                  color: EasyRColors.white,
                  onPressed: controller.productQuantityInCart.value < 1 ? null : () => controller.productQuantityInCart.value -= 1,
                ),
                const SizedBox(width: EasyRSizes.spaceBtwItems),
                Text(controller.productQuantityInCart.value.toString(), style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(width: EasyRSizes.spaceBtwItems),
                EasyRCircularIcon(
                  icon: Iconsax.add,
                  backgroundColor: EasyRColors.black,
                  width: 40,
                  height: 40,
                  color: EasyRColors.white,
                  onPressed: () => controller.productQuantityInCart.value += 1,
                ),
              ],
            ),
            ElevatedButton(
              onPressed: controller.productQuantityInCart.value > 0 ? () => controller.addToCart(product) : null,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(EasyRSizes.md),
                backgroundColor: EasyRColors.black,
                side: const BorderSide(),
              ),
              child: Text(AppLocalizations.of(context)!.nFrontshop('addToCart')),
            ),
          ],
        ),
      ),
    );
  }
}
