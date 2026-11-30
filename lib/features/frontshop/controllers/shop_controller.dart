import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/data/repositories/review/review_repository.dart';
import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FrontShopController extends GetxController {
  static FrontShopController get instance => Get.find();

  RxBool isLoading = true.obs;

  final RxList<SettingsModel> allShops = <SettingsModel>[].obs;
  final RxList<SettingsModel> featuredShops = <SettingsModel>[].obs;
  final RxMap<String, int> shopProductCounts = <String, int>{}.obs;
  final RxMap<String, double> shopAverageRatings = <String, double>{}.obs;
  final RxString searchQuery = ''.obs;

  final _shopRepository = Get.put(SettingsRepository());
  final _productRepository = Get.put(ProductRepository());
  final _reviewRepository = Get.put(ReviewRepository());
  final searchTextController = TextEditingController();

  @override
  void onInit() {
    getFeaturedShops();
    super.onInit();
  }

  void getFeaturedShops() async {
    try {
      isLoading.value = true;

      final shops = await _shopRepository.getAllFrontShops();
      allShops.assignAll(shops);
      featuredShops.assignAll(allShops.where((shop) => shop.businessName.isNotEmpty).take(4).toList());

      // batch-load product counts — one query for all shops
      final userIds = shops.map((s) => s.userId).toList();
      final currency = ProfilesController.instance.preferredCurrency.value;
      final counts = await _productRepository.getShopProductCounts(userIds, currency: currency);
      shopProductCounts.assignAll(counts);

      // batch-load average ratings — one query for all shops
      final ratings = await _reviewRepository.fetchAverageRatingsForShops(userIds);
      shopAverageRatings.assignAll(ratings);

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<ProductModel>> getShopProducts({required String shopOwner, int limit = -1}) async {
    try {
      final currency = ProfilesController.instance.preferredCurrency.value;
      final products = await ProductRepository.instance.getProductsForShop(shopOwner: shopOwner, currency: currency, limit: limit);
      return products;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }
}