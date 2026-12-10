import 'dart:io';

import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/favourite_controller.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:easyriz/features/frontshop/controllers/order_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_products/all_products.dart';
import 'package:easyriz/features/frontshop/screens/checkout/checkout.dart';
import 'package:easyriz/features/frontshop/screens/order/order.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:mocktail/mocktail.dart';
import '../helpers/test_fixtures.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart'
    as admin;
import 'package:easyriz/features/shop/controllers/product/product_controller.dart'
    as admin;
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/features/frontshop/screens/product_details/product_detail.dart';
import 'shopper_mocks.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/frontshop/screens/cart/cart.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/frontshop/screens/wishlist/wishlist.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'screen_support.dart';

class MockProductRepository extends Mock implements ProductRepository {}

class MockReviewRepository extends Mock implements ReviewRepository {}

class MockAdminCategoryController extends Mock
    implements admin.CategoryController {}

class QuietAdminProductController extends admin.ProductController {
  @override
  void onInit() {}
}

class MockAddressController extends Mock implements AddressController {}

class MockFrontOrderController extends Mock implements FrontOrderController {}

void main() {
  late Directory tmp;
  setUpAll(() async => tmp = await initScreenStorage());
  tearDownAll(() => tmp.deleteSync(recursive: true));
  setUp(() async {
    await setUpScreens();
    sl.registerLazySingleton<VariationController>(() => VariationController());
    Get.put<VariationController>(sl<VariationController>(), permanent: true);
    putMock<ProductRepository, MockProductRepository>(MockProductRepository());
    Get.put<FrontProductController>(QuietFrontProductController());
    Get.put(CartController());
  });
  tearDown(tearDownScreens);

  CartItemModel item(
          {String title = 'Red Shirt',
          double price = 2500,
          int quantity = 1}) =>
      CartItemModel(
          productId: 'p1',
          title: title,
          price: price,
          quantity: quantity,
          currency: 'FCFA',
          image: '');

  group('CartScreen', () {
    testWidgets('empty cart shows empty message and no checkout button',
        (tester) async {
      Get.put(CartController());
      await pumpScreen(tester, const CartScreen());
      expect(find.text('Cart is Empty'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsNothing);
    });

    testWidgets('with items shows item and checkout amount (mobile)',
        (tester) async {
      final cart = Get.put(CartController());
      cart.cartItems.add(item(title: 'Red Shirt', price: 2500, quantity: 2));
      cart.updateCart();
      await pumpScreen(tester, const CartScreen());
      expect(find.text('Red Shirt'), findsOneWidget);
      expect(find.byType(ElevatedButton), findsOneWidget);
      expect(find.textContaining('5000'), findsWidgets);
    });

    testWidgets('desktop layout renders with items', (tester) async {
      final cart = Get.put(CartController());
      cart.cartItems.add(item(title: 'Red Shirt'));
      await pumpScreen(tester, const CartScreen(), size: desktopSize);
      expect(find.text('Red Shirt'), findsOneWidget);
    });
  });

  group('FavouriteScreen', () {
    late MockProductRepository repo;
    setUp(() => repo = Get.find<ProductRepository>() as MockProductRepository);

    testWidgets('empty wishlist shows empty message', (tester) async {
      when(() => repo.getFavouritesProducts(any(),
          currency: any(named: 'currency'))).thenAnswer((_) async => []);
      Get.put(FavouritesController());
      await pumpScreen(tester, const FavouriteScreen());
      expect(find.text('Wishlist'), findsWidgets);
      expect(find.text('Wishlist is empty ...'), findsOneWidget);
    });

    testWidgets('shows favourite products in a grid', (tester) async {
      when(() => repo.getFavouritesProducts(any(),
              currency: any(named: 'currency')))
          .thenAnswer(
              (_) async => [TestFixtures.simpleProduct(title: 'Blue Hat')]);
      Get.put(FavouritesController());
      await pumpScreen(tester, const FavouriteScreen());
      expect(find.text('Blue Hat'), findsOneWidget);
    });
  });

  group('AllProductsScreen', () {
    testWidgets('shows title and empty message for no products',
        (tester) async {
      await pumpScreen(tester,
          AllProductsScreen(title: 'Popular', futureMethod: Future.value([])));
      expect(find.text('Popular'), findsOneWidget);
      expect(find.textContaining('FCFA'), findsWidgets);
    });

    testWidgets('lists products with sort dropdown', (tester) async {
      await pumpScreen(
        tester,
        AllProductsScreen(
            title: 'Popular',
            futureMethod: Future.value([
              TestFixtures.simpleProduct(id: 'a', title: 'Zebra Shirt'),
              TestFixtures.simpleProduct(id: 'b', title: 'Apple Shirt'),
            ])),
      );
      expect(find.text('Zebra Shirt'), findsOneWidget);
      expect(find.text('Apple Shirt'), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
    });
  });

  group('CheckoutScreen', () {
    setUp(() {
      final address = MockAddressController();
      when(() => address.selectedAddress).thenReturn(AddressModel.empty().obs);
      sl.registerSingleton<AddressController>(address);
      sl.registerSingleton<CheckoutController>(CheckoutController());
      putMock<FrontOrderController, MockFrontOrderController>(
          MockFrontOrderController());
    });

    testWidgets('mobile: shows item and prompts for address and payment',
        (tester) async {
      final cart = Get.put(CartController());
      cart.cartItems.add(item(title: 'Red Shirt', price: 2000));
      cart.updateCart();
      await pumpScreen(tester, const CheckoutScreen());
      expect(find.text('Order Review'), findsOneWidget);
      expect(find.text('Red Shirt'), findsOneWidget);
      expect(find.text('Select Address'), findsOneWidget);
      expect(find.text('Select Payment method'), findsOneWidget);
    });

    testWidgets('desktop layout renders', (tester) async {
      final cart = Get.put(CartController());
      cart.cartItems.add(item());
      await pumpScreen(tester, const CheckoutScreen(), size: desktopSize);
      expect(find.text('Red Shirt'), findsOneWidget);
    });
  });

  group('OrderScreen', () {
    late MockFrontOrderController orders;
    setUp(() {
      sl.registerSingleton<AddressController>(MockAddressController());
      sl.registerSingleton<CheckoutController>(CheckoutController());
      orders = putMock<FrontOrderController, MockFrontOrderController>(
          MockFrontOrderController());
    });

    testWidgets('no orders shows empty state', (tester) async {
      when(() => orders.fetchUserOrders()).thenAnswer((_) async => []);
      await pumpScreen(tester, const OrderScreen());
      expect(find.text('No Orders Yet'), findsOneWidget);
    });

    testWidgets('lists an order with its id', (tester) async {
      when(() => orders.fetchUserOrders()).thenAnswer((_) async => [
            OrderModel(
              userId: 'u1',
              docId: 'ORD-1234',
              totalAmount: 5000,
              taxCost: 0,
              shippingCost: 0,
              orderDate: DateTime(2025, 1, 2),
              status: OrderStatus.pending,
            ),
          ]);
      await pumpScreen(tester, const OrderScreen());
      expect(find.text('ORD-1234'), findsOneWidget);
    });
  });

  group('ProductDetailScreen', () {
    setUp(() {
      final reviews = putMock<ReviewRepository, MockReviewRepository>(
          MockReviewRepository());
      when(() => reviews.fetchReviews(any())).thenAnswer((_) async => []);
      putMock<admin.CategoryController, MockAdminCategoryController>(
          MockAdminCategoryController());
      Get.put<admin.ProductController>(QuietAdminProductController());
    });

    testWidgets('mobile shows title, price and add-to-cart bar',
        (tester) async {
      await pumpScreen(
          tester,
          ProductDetailScreen(
              product: TestFixtures.simpleProduct(
                  title: 'Leather Bag', price: 7500)));
      expect(find.text('Leather Bag'), findsWidgets);
      expect(find.textContaining('7500'), findsWidgets);
      expect(find.text('Checkout'), findsOneWidget);
    });

    testWidgets('desktop layout shows title and reviews heading',
        (tester) async {
      await pumpScreen(
          tester,
          ProductDetailScreen(
              product: TestFixtures.simpleProduct(title: 'Leather Bag')),
          size: desktopSize);
      expect(find.text('Leather Bag'), findsWidgets);
      expect(find.text('Reviews'), findsOneWidget);
    });
  });
}
