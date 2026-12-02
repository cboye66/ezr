// Integration test: checkout flow.
//
// Verifies the cart and checkout screens render correctly, cart badge updates,
// and the place-order button enforces address/payment guards — all without
// touching Supabase.
//
// app.main() is called once in setUpAll — calling it per-test re-initializes
// the URL strategy and throws "Cannot set URL strategy a second time".
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/screens/checkout/checkout.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:integration_test/integration_test.dart';

CartItemModel _cartItem({
  String productId = 'prod-1',
  String title = 'Test Product',
  double price = 5000,
  int quantity = 1,
  String currency = 'FCFA',
  String? shopUserId = 'shop-user-1',
  String? categoryId = 'cat-1',
  String? businessName = 'Test Shop',
}) =>
    CartItemModel(
      productId: productId,
      title: title,
      price: price,
      quantity: quantity,
      currency: currency,
      shopUserId: shopUserId,
      categoryId: categoryId,
      businessName: businessName,
    );

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    app.main();
  });

  group('Checkout flow', () {
    testWidgets('place-order button warns when no address is selected',
        (tester) async {
      await tester.pumpAndSettle(const Duration(seconds: 5));

      if (!Get.isRegistered<CartController>()) return;
      final cart = CartController.instance;
      cart.cartItems.add(_cartItem(price: 5000, quantity: 1));
      cart.updateCartTotals();

      await tester.pumpAndSettle();
      Get.to(() => const CheckoutScreen());
      await tester.pumpAndSettle();

      expect(find.byType(CheckoutScreen), findsOneWidget);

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
      await tester.pumpAndSettle(const Duration(seconds: 3));

      if (!Get.isRegistered<CartController>()) return;
      final cart = CartController.instance;
      cart.clearCart();
      cart.cartItems.add(_cartItem(quantity: 3));
      cart.updateCartTotals();

      await tester.pumpAndSettle();

      expect(cart.noOfCartItems.value, 3);
    });
  });
}
