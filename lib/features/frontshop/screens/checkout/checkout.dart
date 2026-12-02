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

                /// Coupon Code Widget
                const EasyRCouponCode(),
                const SizedBox(height: EasyRSizes.spaceBtwSections),

                /// Billing section
                EasyRoundedContainer(
                  showBorder: true,
                  backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
                  child: const Column(
                    children: [
                      /// pricig
                      EasyRBillingAmountSection(),
                      SizedBox(height: EasyRSizes.spaceBtwItems),

                      /// divider
                      Divider(),
                      SizedBox(height: EasyRSizes.spaceBtwItems),

                      /// address
                      EasyRBillingPaymentSection(),

                      EasyRBillingAddressSection(),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: ElevatedButton(
          // onPressed: () => Get.to(SuccessScreen(
          //   title: AppLocalizations.of(context)!.nFrontshop('orderSuccess'),
          //   onPressed: () => Get.to(const HomeScreen()),
          // )),
          onPressed: () {
            final subTotal = cartController.totalCartPrice.value;
            if(subTotal > 0) {
              if(checkoutController.selectedPaymentMethod.value.name.isNotEmpty && AddressController.instance.selectedAddress.value.name != '' ) {
                final discount = checkoutController.discountAmount.value;
                final totalAmount = EasyRPricingCalculator.calculateTotalPrice(subTotal, 'US') - discount;
                orderController.processOrder(totalAmount);
              } else {
                EasyRLoaders.warningSnackBar(title: 'Incomplete Details', message: 'Update the delivery address and/or payment method.');
              }
            } else {
               EasyRLoaders.warningSnackBar(title: 'Empty Cart', message: 'Add items in the cart before proceeding');
            }
          },

          // onPressed: subTotal > 0 ?
          //     CheckoutController.instance.selectedPaymentMethod.value.name.isNotEmpty && AddressController.instance.selectedAddress.value.name != '' ?
          //     () => orderController.processOrder(totalAmount) : () => EasyRLoaders.warningSnackBar(title: 'Incomplete Details', message: 'Update the delivery address and/or payment method.')
          //   : () => EasyRLoaders.warningSnackBar(title: 'Empty Cart', message: 'Add items in the cart before proceeding'),
          child: Obx(() {
            final subTotal = cartController.totalCartPrice.value;
            final discount = checkoutController.discountAmount.value;
            final totalAmount = EasyRPricingCalculator.calculateTotalPrice(subTotal, 'US') - discount;
            return Text('${AppLocalizations.of(context)!.nFrontshop('placeOrder')} $totalAmount');
          }),
        ),
      ),
    );
  }
}
