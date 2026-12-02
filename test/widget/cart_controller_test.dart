import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import '../helpers/test_bootstrap.dart';
import '../helpers/test_fixtures.dart';

void main() {
  late CartController cart;

  setUp(() {
    setupTestDependencies();
    cart = CartController();
    Get.put<CartController>(cart, permanent: true);
  });

  tearDown(tearDownTestDependencies);

  group('CartController — add / remove', () {
    test('addOneToCart increases quantity for existing item', () {
      final item = TestFixtures.cartItem(quantity: 1);
      cart.cartItems.add(item);
      cart.updateCartTotals();

      cart.addOneToCart(item);

      expect(cart.cartItems.first.quantity, 2);
      expect(cart.noOfCartItems.value, 2);
    });

    test('addOneToCart adds a new entry for an unknown item', () {
      final item = TestFixtures.cartItem(productId: 'prod-new');
      cart.addOneToCart(item);

      expect(cart.cartItems.length, 1);
      expect(cart.cartItems.first.productId, 'prod-new');
    });

    test('removeOneFromCart decrements quantity', () {
      final item = TestFixtures.cartItem(quantity: 3);
      cart.cartItems.add(item);
      cart.updateCartTotals();

      cart.removeOneFromCart(item);

      expect(cart.cartItems.first.quantity, 2);
    });

    test('removeOneFromCart does nothing for unknown item', () {
      final item = TestFixtures.cartItem(productId: 'prod-other');
      cart.removeOneFromCart(item);

      expect(cart.cartItems.isEmpty, true);
    });
  });

  group('CartController — totals', () {
    test('totalCartPrice sums price × quantity', () {
      cart.cartItems.addAll([
        TestFixtures.cartItem(price: 2000, quantity: 2),
        TestFixtures.cartItem(productId: 'prod-2', price: 1000, quantity: 1),
      ]);
      cart.updateCartTotals();

      expect(cart.totalCartPrice.value, 5000);
    });

    test('clearCart resets all state', () {
      cart.cartItems.add(TestFixtures.cartItem(quantity: 2));
      cart.updateCartTotals();

      cart.clearCart();

      expect(cart.cartItems.isEmpty, true);
      expect(cart.totalCartPrice.value, 0);
      expect(cart.noOfCartItems.value, 0);
    });
  });

  group('CartController — convertToCartItem', () {
    test('uses sale price when available', () {
      final product = TestFixtures.simpleProduct(price: 5000, salePrice: 3500);
      final item = cart.convertToCartItem(product, 1);

      expect(item.price, 3500);
    });

    test('uses regular price when sale price is zero', () {
      final product = TestFixtures.simpleProduct(price: 5000, salePrice: 0);
      final item = cart.convertToCartItem(product, 1);

      expect(item.price, 5000);
    });

    test('carries categoryId from product', () {
      final product = TestFixtures.simpleProduct(categoryId: 'cat-99');
      final item = cart.convertToCartItem(product, 1);

      expect(item.categoryId, 'cat-99');
    });

    test('carries shopUserId from product shop', () {
      final product = TestFixtures.simpleProduct(userId: 'shop-42');
      final item = cart.convertToCartItem(product, 1);

      expect(item.shopUserId, 'shop-42');
    });
  });

  group('CartController — getProductQuantityInCart', () {
    test('returns 0 when product not in cart', () {
      expect(cart.getProductQuantityInCart('missing'), 0);
    });

    test('sums quantities across variations for the same product', () {
      cart.cartItems.addAll([
        CartItemModel(productId: 'p1', title: 'T', quantity: 2, variationId: 'v1'),
        CartItemModel(productId: 'p1', title: 'T', quantity: 3, variationId: 'v2'),
      ]);
      expect(cart.getProductQuantityInCart('p1'), 5);
    });
  });

  group('CartController — persistence', () {
    test('saveCartItems writes to local storage', () async {
      cart.cartItems.add(TestFixtures.cartItem());
      cart.saveCartItems();

      final stored = testStorage.readData<List<dynamic>>('cartItems');
      expect(stored, isNotNull);
      expect(stored!.length, 1);
    });

    test('loadCartItems restores items from storage', () async {
      final item = TestFixtures.cartItem(price: 1234, quantity: 2);
      await testStorage.writeData('cartItems', [item.toJson()]);

      cart.loadCartItems();

      expect(cart.cartItems.length, 1);
      expect(cart.cartItems.first.price, 1234);
      expect(cart.cartItems.first.quantity, 2);
    });
  });
}
