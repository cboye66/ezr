import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';

import '../../../../../utils/constants/sizes.dart';

class EasyRBillingAmountSection extends StatelessWidget {
  const EasyRBillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final currency = cartController.cartItems.isNotEmpty ? cartController.cartItems.first.currency : EasyRCurrencies.defaultCurrency;
    final subtotal = cartController.totalCartPrice.value;
    final taxOnItems = double.parse(EasyRPricingCalculator.calculateTax(subtotal, 'Any'));
    final deliveryCost = double.parse(EasyRPricingCalculator.calculateShippingCost(subtotal, 'Any'));
    final totalCost = EasyRPricingCalculator.calculateTotalPrice(subtotal, 'Any');
    return Column(
      children: [
        // Total price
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
        const SizedBox(
          height: EasyRSizes.spaceBtwItems / 2,
        ),

        /// shipping fee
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
        const SizedBox(
          height: EasyRSizes.spaceBtwItems / 2,
        ),

        /// tax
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
        const SizedBox(
          height: EasyRSizes.spaceBtwItems / 2,
        ),

        // Total price
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              AppLocalizations.of(context)!.nFrontshop('total'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              '$currency $totalCost',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ],
    );
  }
}
