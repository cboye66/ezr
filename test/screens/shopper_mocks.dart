import 'package:easyriz/features/frontpersonalization/controllers/notification_controller.dart';
import 'package:easyriz/features/frontshop/controllers/banner_controller.dart';
import 'package:easyriz/features/frontshop/controllers/brand_controller.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/frontshop/controllers/product_controller.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/shop/models/Banners/banner_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'screen_support.dart';

class MockFrontProductController extends Mock
    implements FrontProductController {}

class MockFrontBrandController extends Mock implements FrontBrandController {}

class MockFrontCategoryController extends Mock
    implements FrontCategoryController {}

class MockFrontBannerController extends Mock implements FrontBannerController {}

class MockFrontShopController extends Mock implements FrontShopController {}

class MockNotificationController extends Mock
    implements NotificationController {}

/// Real pricing/stock helpers (used by product cards) without the network onInit.
class QuietFrontProductController extends FrontProductController {
  @override
  void onInit() {}
}

class ShopperMocks {
  late MockFrontProductController product;
  late MockFrontBrandController brand;
  late MockFrontCategoryController category;
  late MockFrontBannerController banner;
  late MockFrontShopController shop;
  late MockNotificationController notification;

  final featuredProducts = <ProductModel>[].obs;
  final searchResults = <ProductModel>[].obs;
  final searchQuery = ''.obs;
  final productsLoading = false.obs;
  final brandsLoading = false.obs;
  final allBrands = <BrandModel>[].obs;
  final featuredBrands = <BrandModel>[].obs;
  final brandQuery = ''.obs;
  final categoriesLoading = false.obs;
  final featuredCategories = <CategoryModel>[].obs;
  final shopsLoading = false.obs;
  final allShops = <SettingsModel>[].obs;
  final shopQuery = ''.obs;

  List<ProductModel> productsForCategory = [];
  List<CategoryModel> subCategories = [];

  /// Registers stubbed home/store/shop controllers with GetX.
  ShopperMocks() {
    product = putMock<FrontProductController, MockFrontProductController>(
        MockFrontProductController());
    when(() => product.searchTextController)
        .thenReturn(TextEditingController());
    when(() => product.searchQuery).thenReturn(searchQuery);
    when(() => product.isSearching).thenReturn(false.obs);
    when(() => product.searchResults).thenReturn(searchResults);
    when(() => product.isLoading).thenReturn(productsLoading);
    when(() => product.featuredProducts).thenReturn(featuredProducts);
    when(() => product.fetchAllFeaturedProducts())
        .thenAnswer((_) async => featuredProducts.toList());

    brand = putMock<FrontBrandController, MockFrontBrandController>(
        MockFrontBrandController());
    when(() => brand.isLoading).thenReturn(brandsLoading);
    when(() => brand.allBrands).thenReturn(allBrands);
    when(() => brand.featuredBrands).thenReturn(featuredBrands);
    when(() => brand.searchQuery).thenReturn(brandQuery);
    when(() => brand.searchTextController).thenReturn(TextEditingController());
    when(() => brand.getBrandsForCategory(any()))
        .thenAnswer((_) async => <BrandModel>[]);

    when(() => brand.getBrandProducts(
        brandName: any(named: 'brandName'),
        limit: any(named: 'limit'))).thenAnswer((_) async => <ProductModel>[]);

    category = putMock<FrontCategoryController, MockFrontCategoryController>(
        MockFrontCategoryController());
    when(() => category.isLoading).thenReturn(categoriesLoading);
    when(() => category.featuredCategories).thenReturn(featuredCategories);
    when(() => category.getSubCategories(any()))
        .thenAnswer((_) async => subCategories);
    when(() => category.getCategoryProducts(
            categoryId: any(named: 'categoryId'), limit: any(named: 'limit')))
        .thenAnswer((_) async => productsForCategory);

    banner = putMock<FrontBannerController, MockFrontBannerController>(
        MockFrontBannerController());
    when(() => banner.isLoading).thenReturn(false.obs);
    when(() => banner.activeBanners).thenReturn(<BannerModel>[].obs);
    when(() => banner.carouselCurrentIndex).thenReturn(0.obs);

    shop = putMock<FrontShopController, MockFrontShopController>(
        MockFrontShopController());
    when(() => shop.isLoading).thenReturn(shopsLoading);
    when(() => shop.allShops).thenReturn(allShops);
    when(() => shop.searchQuery).thenReturn(shopQuery);
    when(() => shop.searchTextController).thenReturn(TextEditingController());
    when(() => shop.shopProductCounts).thenReturn(<String, int>{}.obs);
    when(() => shop.shopAverageRatings).thenReturn(<String, double>{}.obs);

    notification = putMock<NotificationController, MockNotificationController>(
        MockNotificationController());
    when(() => notification.unreadCount).thenReturn(3.obs);
  }
}
