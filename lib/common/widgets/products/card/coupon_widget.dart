import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../containers/rounded_container.dart';

class EasyRCouponCode extends StatelessWidget {
  const EasyRCouponCode({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    final controller = CheckoutController.instance;
    final subTotal = CartController.instance.totalCartPrice.value;

    return Obx(() {
      final applied = controller.appliedCoupon.value;
      final error = controller.couponError.value;
      final loading = controller.couponLoading.value;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EasyRoundedContainer(
            showBorder: true,
            backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
            padding: const EdgeInsets.only(
              top: EasyRSizes.sm,
              bottom: EasyRSizes.sm,
              left: EasyRSizes.md,
              right: EasyRSizes.sm,
            ),
            child: Row(
              children: [
                Flexible(
                  child: TextFormField(
                    controller: controller.couponTextController,
                    enabled: applied == null,
                    decoration: InputDecoration(
                      hintText: applied == null
                          ? 'Have a promo code? Enter it here'
                          : applied.code,
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                ),
                applied != null
                    ? IconButton(
                        icon: const Icon(Iconsax.close_circle, color: EasyRColors.error),
                        onPressed: controller.removeCoupon,
                        tooltip: 'Remove coupon',
                      )
                    : SizedBox(
                        width: 80,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            foregroundColor: dark
                                ? EasyRColors.white.withValues(alpha: 0.5)
                                : EasyRColors.dark.withValues(alpha: 0.5),
                            backgroundColor: Colors.grey.withValues(alpha: 0.2),
                            side: BorderSide(color: Colors.grey.withValues(alpha: 0.1)),
                          ),
                          onPressed: loading ? null : () => controller.applyCoupon(subTotal, CartController.instance.cartItems.toList()),
                          child: loading
                              ? const SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Text('Apply'),
                        ),
                      ),
              ],
            ),
          ),

          if (applied != null)
            Padding(
              padding: const EdgeInsets.only(top: EasyRSizes.xs, left: EasyRSizes.sm),
              child: Row(
                children: [
                  const Icon(Iconsax.ticket_discount, color: EasyRColors.success, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${applied.code} applied — ${controller.discountAmount.value.toStringAsFixed(0)} off',
                    style: Theme.of(context)
                        .textTheme
                        .labelSmall!
                        .copyWith(color: EasyRColors.success),
                  ),
                ],
              ),
            ),

          if (error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: EasyRSizes.xs, left: EasyRSizes.sm),
              child: Text(
                error,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall!
                    .copyWith(color: EasyRColors.error),
              ),
            ),
        ],
      );
    });
  }
}
