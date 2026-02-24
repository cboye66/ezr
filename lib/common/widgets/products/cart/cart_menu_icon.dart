import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../features/frontshop/screens/cart/cart.dart';

class EasyRCartCounterIcon extends StatelessWidget {
  const EasyRCartCounterIcon({
    super.key, this.iconColor, this.counterBgColor, this.counterTextColor
  });

  final Color? iconColor, counterBgColor, counterTextColor;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CartController());
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        IconButton(
          onPressed: () => Get.to(const CartScreen()),
          icon: Icon(Iconsax.shopping_bag, color: iconColor),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: counterBgColor ?? (dark ? EasyRColors.white : EasyRColors.black),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Obx(
                () => Text(
                  controller.noOfCartItems.value.toString(), 
                  style: Theme.of(context).textTheme.titleMedium!.apply(color: counterTextColor ?? (dark ? EasyRColors.black : EasyRColors.white), fontSizeFactor: 1.0),
                )
              ),
            ),
          ),
        )
      ],
    );
  }
}