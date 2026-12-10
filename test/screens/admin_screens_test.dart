import 'dart:io';

import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/data/repositories/coupon/coupon_repository.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/user/user_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/models/Banners/banner_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_category_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/banner.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/brands.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/categories.dart';
import 'package:easyriz/features/shop/presentation/screens/coupon/all_coupons/coupons.dart';
import 'package:easyriz/features/shop/presentation/screens/customer/all_customers/customers.dart';
import 'package:easyriz/features/shop/presentation/screens/dashboard/dashboard.dart';
import 'package:easyriz/features/shop/presentation/screens/order/all_orders/orders.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/products.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/test_fixtures.dart';
import 'screen_support.dart';

class MockBannerRepo extends Mock implements BannerRepository {}

class MockBrandRepo extends Mock implements BrandRepository {}

class MockCategoryRepo extends Mock implements CategoryRepository {}

class MockCouponRepo extends Mock implements CouponRepository {}

class MockOrderRepo extends Mock implements OrderRepository {}

class MockAdminProductRepo extends Mock implements ProductRepository {}

class MockUserRepo extends Mock implements UserRepository {}

class MockAdminSettings extends Mock implements SettingsController {}

void main() {
  late Directory tmp;
  late MockBannerRepo banners;
  late MockBrandRepo brands;
  late MockCategoryRepo categories;
  late MockCouponRepo coupons;
  late MockOrderRepo orders;
  late MockAdminProductRepo products;
  late MockUserRepo users;

  setUpAll(() async {
    tmp = await initScreenStorage();
    registerFallbackValue(UserRole.admin);
  });
  tearDownAll(() => tmp.deleteSync(recursive: true));

  setUp(() async {
    await setUpScreens();
    final settings = MockAdminSettings();
    when(() => settings.settings).thenReturn(SettingsModel(
            userId: 'admin-1', userRole: 'admin', businessName: 'Admin Shop')
        .obs);
    when(() => settings.loading).thenReturn(false.obs);
    sl.registerSingleton<SettingsController>(settings);
    when(() => screenProfiles.profiles)
        .thenReturn(ProfilesModel(userId: 'admin-1', username: 'boss').obs);
    when(() => screenProfiles.loading).thenReturn(false.obs);

    banners = putMock<BannerRepository, MockBannerRepo>(MockBannerRepo());
    brands = putMock<BrandRepository, MockBrandRepo>(MockBrandRepo());
    categories =
        putMock<CategoryRepository, MockCategoryRepo>(MockCategoryRepo());
    coupons = putMock<CouponRepository, MockCouponRepo>(MockCouponRepo());
    orders = putMock<OrderRepository, MockOrderRepo>(MockOrderRepo());
    products = putMock<ProductRepository, MockAdminProductRepo>(
        MockAdminProductRepo());
    users = putMock<UserRepository, MockUserRepo>(MockUserRepo());

    when(() => banners.getAllBanners()).thenAnswer((_) async => [
          BannerModel(
              id: 'b1',
              userId: 'u',
              imageUrl: '',
              targetScreen: '/summer-sale',
              active: true),
        ]);
    when(() => brands.getAllBrands()).thenAnswer((_) async => [
          BrandModel(
              id: 'br1',
              name: 'Acme Brand',
              image: '',
              userId: 'u',
              productsCount: 2,
              isFeatured: true),
        ]);
    when(() => brands.getAllBrandCategories())
        .thenAnswer((_) async => <BrandCategoryModel>[]);
    when(() => categories.getAllCategories()).thenAnswer((_) async => [
          CategoryModel(
              id: 'c1',
              name: 'Gadgets',
              image: '',
              userId: 'u',
              isFeatured: true),
        ]);
    when(() => coupons.getAllCoupons(createdBy: any(named: 'createdBy')))
        .thenAnswer((_) async => [
              TestFixtures.percentageCoupon(code: 'SAVE10'),
            ]);
    when(() => orders.getAllOrders()).thenAnswer((_) async => [
          OrderModel(
              id: 'o1',
              userId: 'u',
              docId: 'ORD-1001',
              totalAmount: 7500,
              taxCost: 0,
              shippingCost: 0,
              orderDate: DateTime(2024, 5, 1),
              status: OrderStatus.pending),
        ]);
    when(() => products.getAllProducts()).thenAnswer((_) async => [
          TestFixtures.simpleProduct(title: 'Widget Pro')
            ..createdAt = DateTime(2024, 5, 1)
        ]);
    when(() => users.getAllUsers()).thenAnswer((_) async => [
          UserModel(
              id: 'cu1',
              email: 'cust@example.com',
              username: 'custname',
              phoneNumber: '670000000'),
        ]);
  });
  tearDown(tearDownScreens);

  Widget withBloc(Widget c) =>
      BlocProvider.value(value: newMockAuthBloc(), child: c);

  final screens = <String, (Widget, String)>{
    'brands': (const BrandsScreen(), 'Acme Brand'),
    'categories': (const CategoriesScreen(), 'Gadgets'),
    'banners': (const BannerScreen(), 'Summer-sale'),
    'coupons': (const CouponsScreen(), 'SAVE10'),
    'orders': (const OrdersScreen(), 'ORD-1001'),
    'products': (const ProductsScreen(), 'Widget Pro'),
    'customers': (const CustomerScreen(), 'custname'),
  };

  for (final entry in screens.entries) {
    for (final size in {'desktop': desktopSize, 'mobile': mobileSize}.entries) {
      testWidgets('${entry.key} lists its items on ${size.key}', (t) async {
        await pumpScreen(t, entry.value.$1, size: size.value, wrap: withBloc);
        await t.pump(const Duration(milliseconds: 200));
        expect(find.textContaining(entry.value.$2), findsWidgets);
      });
    }
  }

  testWidgets('empty brand table renders without errors', (t) async {
    when(() => brands.getAllBrands()).thenAnswer((_) async => []);
    await pumpScreen(t, const BrandsScreen(),
        size: desktopSize, wrap: withBloc);
    await t.pump(const Duration(milliseconds: 200));
    expect(find.textContaining('Acme Brand'), findsNothing);
  });

  for (final size in {'desktop': desktopSize, 'mobile': mobileSize}.entries) {
    testWidgets('dashboard renders on ${size.key}', (t) async {
      await pumpScreen(t, const DashboardScreen(),
          size: size.value, wrap: withBloc);
      await t.pump(const Duration(milliseconds: 300));
      expect(find.textContaining('7500.00'), findsWidgets);
    });
  }
}
