import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FrontBrandController extends GetxController {
  static FrontBrandController get instance => Get.find();

  RxBool isLoading = true.obs;

  final RxList<BrandModel> allBrands = <BrandModel>[].obs;
  final RxList<BrandModel> featuredBrands = <BrandModel>[].obs;
  final RxString searchQuery = ''.obs;

  final _brandRepository = Get.put(BrandRepository());

  final searchTextController = TextEditingController();

  @override
  void onInit() {
    getFeaturedBrands();
    super.onInit();
  }

  void getFeaturedBrands() async {
    try {
      isLoading.value = true;

      final brands = await _brandRepository.getAllFrontBrands();
      allBrands.assignAll(brands);

      featuredBrands.assignAll(allBrands.where((brand) => brand.isFeatured).take(6).toList());

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async {
    try {
      
      final brands = await _brandRepository.getBrandsForCategory(categoryId);
      return brands;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }

  Future<List<ProductModel>> getBrandProducts({required String brandName, int limit = -1}) async {
    try {
      final currency = ProfilesController.instance.preferredCurrency.value;
      final products = await ProductRepository.instance.getProductsForBrand(brandName: brandName, currency: currency, limit: limit);
      return products;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }
}