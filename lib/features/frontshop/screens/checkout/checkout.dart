import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/features/frontshop/controllers/order_controller.dart';
import 'package:easyriz/features/frontshop/screens/checkout/widgets/billing_address_section.dart';
import 'package:easyriz/features/frontshop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:easyriz/utils/helpers/pricing_calculator.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/card/coupon_widget.dart';
import '../cart/widgets/cart_items.dart';
import 'widgets/billing_payment_section.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final orderController = Get.put(FrontOrderController());
    final checkoutController = CheckoutController.instance;
    final dark = EasyRHelperFunctions.isDarkMode(context);
    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;

    final placeOrderButton = Obx(() {
      final subTotal = cartController.totalCartPrice.value;
      final discount = checkoutController.discountAmount.value;
      final totalAmount = EasyRPricingCalculator.calculateTotalPrice(subTotal, 'US') - discount;
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            final sub = cartController.totalCartPrice.value;
            if (sub > 0) {
              if (checkoutController.selectedPaymentMethod.value.name.isNotEmpty &&
                  AddressController.instance.selectedAddress.value.name != '') {
                final disc = checkoutController.discountAmount.value;
                final total = EasyRPricingCalculator.calculateTotalPrice(sub, 'US') - disc;
                orderController.processOrder(total);
              } else {
                EasyRLoaders.warningSnackBar(title: 'Incomplete Details', message: 'Update the delivery address and/or payment method.');
              }
            } else {
              EasyRLoaders.warningSnackBar(title: 'Empty Cart', message: 'Add items in the cart before proceeding');
            }
          },
          child: Text('${AppLocalizations.of(context)!.nFrontshop('placeOrder')} $totalAmount'),
        ),
      );
    });

    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('orderReview'),
            style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: EasyRWideScreenWrapper(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(
              children: [
                const EasyRCartItems(showAddRemoveButton: false),
                const SizedBox(height: EasyRSizes.spaceBtwSections),

                const EasyRCouponCode(),
                const SizedBox(height: EasyRSizes.spaceBtwSections),

                EasyRoundedContainer(
                  showBorder: true,
                  backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
                  child: const Column(
                    children: [
                      EasyRBillingAmountSection(),
                      SizedBox(height: EasyRSizes.spaceBtwItems),
                      Divider(),
                      SizedBox(height: EasyRSizes.spaceBtwItems),
                      EasyRBillingPaymentSection(),
                      EasyRBillingAddressSection(),
                    ],
                  ),
                ),

                if (isDesktop) ...[
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  placeOrderButton,
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: isDesktop
          ? null
          : Padding(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: placeOrderButton,
            ),
    );
  }
}
