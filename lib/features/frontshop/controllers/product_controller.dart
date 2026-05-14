import 'package:easyriz/data/repositories/product/product_repository.dart';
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
  RxList<ProductModel> allProducts = <ProductModel>[].obs;
  RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  RxString searchQuery = ''.obs;

  final _productRepository = Get.put(ProductRepository());
  final searchTextController = TextEditingController();


  @override
  void onInit() {

    fetchFeaturedProducts();
    super.onInit();
  }

  void fetchFeaturedProducts() async {
    try {
      isLoading.value = true;

      if (allProducts.isEmpty) {
        allProducts.assignAll(await _productRepository.getFeaturedProducts());
      }

      featuredProducts.assignAll(allProducts.where((pdt) => pdt.isFeatured ?? true).take(4).toList());
      //featuredCategories.assignAll(allCategories.where((cat)=> cat.isFeatured && cat.parentId != null ).take(8).toList());

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<ProductModel>> fetchAllFeaturedProducts() async {
    try {
      final products = await _productRepository.getAllFeaturedProducts();
        //.then((products) => products.where((pdt) => pdt.isFeatured ?? true).toList());

      return products; 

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
        return '$smallestPrice - FCFA $largestPrice';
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