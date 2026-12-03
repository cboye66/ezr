import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/screens/cart/widgets/cart_items.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final isDesktop = MediaQuery.of(context).size.width >= EasyRSizes.desktopScreenSize;
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('cart'),
            style: Theme.of(context).textTheme.headlineSmall),
        showBackArrow: true,
      ),
      body: Obx(
        () {
          final emptyWidget = EasyRAnimationLoaderWidget(
            text: 'Cart is Empty',
            animation: EasyRImages.loadingJuggleAnimation,
            showAction: true, actionText: 'Start Shopping',
            onActionPressed: () => Get.off(() => const BottomNavigationMenu()),
          );
          if (cartController.cartItems.isEmpty) return emptyWidget;
          return EasyRWideScreenWrapper(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                child: Column(
                  children: [
                    EasyRCartItems(),
                    if (isDesktop) ...[
                      const SizedBox(height: EasyRSizes.spaceBtwSections),
                      _CheckoutButton(cartController: cartController),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: isDesktop
          ? null
          : Obx(() => cartController.cartItems.isEmpty
              ? const SizedBox()
              : Padding(
                  padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                  child: _CheckoutButton(cartController: cartController),
                )),
    );
  }
}

class _CheckoutButton extends StatelessWidget {
  const _CheckoutButton({required this.cartController});
  final CartController cartController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => Get.toNamed(BaseRoutes.checkout),
        child: Obx(
          () => Text(
            '${AppLocalizations.of(context)!.nFrontshop('checkoutAmount')} (${cartController.totalCartPrice.toStringAsFixed(0)}) ${cartController.cartItems.isNotEmpty ? cartController.cartItems.first.currency : ''}'
          ),
        ),
      ),
    );
  }
}
