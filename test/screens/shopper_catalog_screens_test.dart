import 'dart:io';

import 'package:easyriz/features/frontshop/controllers/cart_controller.dart';
import 'package:easyriz/features/frontshop/controllers/variation_controller.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/front_shops.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops.dart';
import 'package:easyriz/features/frontshop/screens/home/home.dart';
import 'package:easyriz/features/frontshop/screens/store/store.dart';
import 'package:easyriz/features/frontshop/screens/sub_category/sub_categories.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'screen_support.dart';
import 'shopper_mocks.dart';

void main() {
  late Directory tmp;
  late ShopperMocks m;
  setUpAll(() async => tmp = await initScreenStorage());
  tearDownAll(() => tmp.deleteSync(recursive: true));
  setUp(() async {
    await setUpScreens();
    sl.registerLazySingleton<VariationController>(() => VariationController());
    Get.put<VariationController>(sl<VariationController>(), permanent: true);
    Get.put(CartController());
    m = ShopperMocks();
  });
  tearDown(tearDownScreens);

  final category = CategoryModel(
      id: 'c1', name: 'Shoes', image: '', userId: 'u1', isFeatured: true);

  group('HomeScreen', () {
    testWidgets('shows header, search field and empty-products message',
        (tester) async {
      await pumpScreen(tester, const HomeScreen());
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.byIcon(Icons.notifications_outlined), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.textContaining('FCFA'), findsWidgets);
    });

    testWidgets('typing in search updates the query', (tester) async {
      await pumpScreen(tester, const HomeScreen());
      await tester.enterText(find.byType(TextFormField), 'shirt');
      await tester.pump();
      expect(m.searchQuery.value, 'shirt');
      expect(find.textContaining('FCFA'), findsWidgets);
    });

    testWidgets('renders on desktop width', (tester) async {
      await pumpScreen(tester, const HomeScreen(), size: desktopSize);
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });

  group('StoreScreen', () {
    testWidgets('mobile layout shows title and category tabs', (tester) async {
      m.featuredCategories.add(category);
      await pumpScreen(tester, const StoreScreen());
      expect(find.text('Store'), findsWidgets);
      expect(find.text('Shoes'), findsWidgets);
    });

    testWidgets('desktop layout shows category tabs', (tester) async {
      m.featuredCategories.add(category);
      await pumpScreen(tester, const StoreScreen(), size: desktopSize);
      expect(find.text('Shoes'), findsWidgets);
    });
  });

  group('SubCategoriesScreen', () {
    testWidgets('lists sub-category with empty-products message',
        (tester) async {
      m.subCategories = [
        CategoryModel(
            id: 's1', name: 'Sneakers', image: '', userId: 'u1', parentId: 'c1')
      ];
      await pumpScreen(tester, SubCategoriesScreen(category: category));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Shoes'), findsOneWidget);
      expect(find.textContaining('Sneakers'), findsWidgets);
    });
  });

  group('AllFrontShopsScreen', () {
    testWidgets('empty shops shows message', (tester) async {
      await pumpScreen(tester, const AllFrontShopsScreen(showBackArrow: true));
      expect(find.textContaining('FCFA'), findsWidgets);
    });

    testWidgets('shows a shop card and filters by search', (tester) async {
      m.allShops.add(SettingsModel(userId: 'u1', businessName: 'Alpha Store'));
      m.allShops.add(SettingsModel(userId: 'u2', businessName: 'Beta Mart'));
      await pumpScreen(tester, const AllFrontShopsScreen());
      expect(find.text('Alpha Store'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'beta');
      await tester.pump();
      expect(find.text('Alpha Store'), findsNothing);
      expect(find.text('Beta Mart'), findsOneWidget);
    });
  });

  group('AllBrandsShopsScreen', () {
    testWidgets('shows featured brands only and searches all', (tester) async {
      m.allBrands.addAll([
        BrandModel(
            id: 'b1',
            name: 'Nike',
            image: '',
            userId: 'u',
            productsCount: 1,
            isFeatured: true),
        BrandModel(
            id: 'b2',
            name: 'Puma',
            image: '',
            userId: 'u',
            productsCount: 1,
            isFeatured: false),
      ]);
      await pumpScreen(tester, const AllBrandsShopsScreen());
      expect(find.text('Nike'), findsOneWidget);
      expect(find.text('Puma'), findsNothing);
      await tester.enterText(find.byType(TextFormField), 'pum');
      await tester.pump();
      expect(find.text('Puma'), findsOneWidget);
    });
  });
}
