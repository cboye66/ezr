import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:get/get.dart';

class EasyRBillingAmountSection extends StatelessWidget {
  const EasyRBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final checkoutController = CheckoutController.instance;
    final currency = cartController.cartItems.isNotEmpty
        ? cartController.cartItems.first.currency
        : EasyRCurrencies.defaultCurrency;
    final subtotal = cartController.totalCartPrice.value;
    final taxOnItems = double.parse(EasyRPricingCalculator.calculateTax(subtotal, 'Any'));
    final deliveryCost = double.parse(EasyRPricingCalculator.calculateShippingCost(subtotal, 'Any'));

    return Obx(() {
      final discount = checkoutController.discountAmount.value;
      final totalCost = EasyRPricingCalculator.calculateTotalPrice(subtotal, 'Any') - discount;

      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.nFrontshop('subtotal'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '$currency $subtotal',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.nFrontshop('shippingFee'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '$currency ${deliveryCost.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.nFrontshop('taxFee'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '$currency ${taxOnItems.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),

          if (discount > 0) ...[
            const SizedBox(height: EasyRSizes.spaceBtwItems / 2),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Coupon discount',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: EasyRColors.success),
                ),
                Text(
                  '- $currency ${discount.toStringAsFixed(0)}',
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(color: EasyRColors.success),
                ),
              ],
            ),
          ],

          const SizedBox(height: EasyRSizes.spaceBtwItems / 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppLocalizations.of(context)!.nFrontshop('total'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                '$currency ${totalCost.toStringAsFixed(0)}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ],
      );
    });
  }
}
