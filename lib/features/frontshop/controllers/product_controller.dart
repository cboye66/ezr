import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FrontProductController extends GetxController {

  static FrontProductController get instance => Get.find();

  RxBool isLoading = false.obs;
  RxBool isSearching = false.obs;
  RxList<ProductModel> allProducts = <ProductModel>[].obs;
  RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  RxList<ProductModel> searchResults = <ProductModel>[].obs;
  RxString searchQuery = ''.obs;
  String? _lastSearchQuery;

  final _productRepository = Get.put(ProductRepository());
  final searchTextController = TextEditingController();


  @override
  void onInit() {
    fetchFeaturedProducts();
    ever(ProfilesController.instance.preferredCurrency, (_) => fetchFeaturedProducts());
    // Debounce: wait 400ms after last keystroke before fetching search results
    debounce(searchQuery, _onSearchQueryChanged, time: const Duration(milliseconds: 400));
    super.onInit();
  }

  void _onSearchQueryChanged(String query) async {
    if (query.length <= 2) {
      _lastSearchQuery = null;
      searchResults.clear();
      return;
    }
    if (query == _lastSearchQuery) return;
    _lastSearchQuery = query;
    try {
      isSearching.value = true;
      final all = await _productRepository.getAllFeaturedProducts(currency: _currency);
      final q = query.toLowerCase();
      searchResults.assignAll(all.where((p) =>
        p.title.toLowerCase().contains(q) ||
        (p.description?.toLowerCase().contains(q) ?? false)));
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      searchResults.clear();
    } finally {
      isSearching.value = false;
    }
  }

  String get _currency => ProfilesController.instance.preferredCurrency.value;

  void fetchFeaturedProducts() async {
    try {
      isLoading.value = true;
      allProducts.assignAll(await _productRepository.getFeaturedProducts(currency: _currency));
      featuredProducts.assignAll(allProducts.where((pdt) => pdt.isFeatured ?? true).take(4).toList());
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<ProductModel>> fetchAllFeaturedProducts() async {
    try {
      return await _productRepository.getAllFeaturedProducts(currency: _currency);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }  

  String getProductPrice(ProductModel product) {
    double smallestPrice = double.infinity;
    double largestPrice = 0.0;

    if(product.productType == ProductType.single.toString()) {
      return (product.salePrice > 0.0 ? product.salePrice : product.price).toString();
    } else {
      // if(product.productVariations == null || product.productVariations!.isEmpty) {
      //   return '0.0';
      // }
      for (var variation in product.productVariations!) {
        double priceToConsider = variation.salePrice > 0.0 ? variation.salePrice : variation.price;

        if(priceToConsider < smallestPrice) {
          smallestPrice = priceToConsider;
        }

        if(priceToConsider > largestPrice) {
          largestPrice = priceToConsider;
        }
      }

      if(smallestPrice.isEqual(largestPrice)) {
        return largestPrice.toString();
      } else {
        return '$smallestPrice - $largestPrice';
      }
    }
  }

  String? calculateSalePercentage(double originalPrice, double? salePrice) {
    if(salePrice == null || salePrice <= 0.0 || (originalPrice - salePrice) < 0.0) return null;
    if(originalPrice <= 0) return null;

    double percentage = ((originalPrice - salePrice) / originalPrice) * 100;
    return percentage.toStringAsFixed(0); 
  }

  String getProductStockStatus (int stock) {
    return stock > 0 ? 'In Stock' : 'Out of Stock';
  }
}