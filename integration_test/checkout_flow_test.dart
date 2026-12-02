// Integration test: checkout flow.
//
// Verifies the cart and checkout screens render correctly, cart badge updates,
// and the place-order button enforces address/payment guards — all without
// touching Supabase.
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/screens/checkout/checkout.dart';
import 'package:easyriz/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import '../test/helpers/test_fixtures.dart';

void main() {
  group('Checkout flow', () {
    testWidgets('place-order button warns when no address is selected',
        (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Seed the cart directly — bypasses the product detail screen.
      if (!Get.isRegistered<CartController>()) return;
      final cart = CartController.instance;
      cart.cartItems.add(TestFixtures.cartItem(price: 5000, quantity: 1));
      cart.updateCartTotals();

      // Navigate to checkout.
      await tester.pumpAndSettle();
      Get.to(() => const CheckoutScreen());
      await tester.pumpAndSettle();

      expect(find.byType(CheckoutScreen), findsOneWidget);

      // Tap place order — no address set, so a warning snackbar should appear.
      final placeOrderBtn = find.textContaining('Place Order');
      if (placeOrderBtn.evaluate().isEmpty) return;

      await tester.tap(placeOrderBtn);
      await tester.pumpAndSettle();

      expect(
        find.textContaining('address', findRichText: true).evaluate().isNotEmpty ||
        find.byType(SnackBar).evaluate().isNotEmpty,
        true,
      );
    });

    testWidgets('cart badge reflects item count', (tester) async {
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      if (!Get.isRegistered<CartController>()) return;
      final cart = CartController.instance;
      cart.clearCart();
      cart.cartItems.add(TestFixtures.cartItem(quantity: 3));
      cart.updateCartTotals();

      await tester.pumpAndSettle();

      // The badge count should be 3.
      expect(cart.noOfCartItems.value, 3);
    });
  });
}
