import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../features/frontshop/screens/cart/cart.dart';

class EasyRCartCounterIcon extends StatelessWidget {
  const EasyRCartCounterIcon({
    super.key, required this.iconColor, required this.onPressed,
  });

  final Color iconColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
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
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Text('13', style: Theme.of(context).textTheme.titleMedium!.apply(color: EasyRColors.white, fontSizeFactor: 1.0),),
            ),
          ),
        )
      ],
    );
  }
}