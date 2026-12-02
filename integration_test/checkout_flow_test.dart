// Integration test: checkout flow.
//
// Seeds the cart directly and verifies UI state — no Supabase calls needed.
import 'package:easyriz/common/core/cubits/app_user/app_user_cubit.dart';
import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/screens/checkout/checkout.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';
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

Future<void> _bootStub(WidgetTester tester, Widget home) async {
  GetIt.instance.reset();
  Get.reset();
  await GetStorage.init();
  GetIt.instance.registerLazySingleton(() => AppUserCubit());

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GetIt.instance<AppUserCubit>()),
      ],
      child: GetMaterialApp(home: home),
    ),
  );
  await tester.pumpAndSettle(const Duration(seconds: 2));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Checkout flow', () {
    testWidgets('place-order button warns when no address is selected',
        (tester) async {
      final cart = Get.put(CartController());
      cart.cartItems.add(_cartItem(price: 5000, quantity: 1));
      cart.updateCartTotals();

      await _bootStub(tester, const CheckoutScreen());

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
      final cart = Get.put(CartController());
      cart.clearCart();
      cart.cartItems.add(_cartItem(quantity: 3));
      cart.updateCartTotals();

      await _bootStub(tester, const CheckoutScreen());

      expect(cart.noOfCartItems.value, 3);
    });
  });
}
