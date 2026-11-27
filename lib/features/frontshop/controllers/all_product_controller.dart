import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class AllProductsController extends GetxController {
  static AllProductsController get instance => Get.find();

  final repository = ProductRepository.instance;

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxString selectedSortOption = 'Name'.obs;

  Future<List<ProductModel>> getAllProductsByQuery(String query) async {
    try {
      final currency = ProfilesController.instance.preferredCurrency.value;
      final products = await repository.getAllFeaturedProducts(currency: currency);
      return products;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }

  void sortProducts(String option) {
    selectedSortOption.value = option;

    if (option == 'Name') {
      products.sort((a, b) => a.title.compareTo(b.title));
    } else if (option == 'Higher Price') {
      products.sort((a, b) => b.price.compareTo(a.price));
    } else if (option == 'Lower Price') {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (option == 'Newest') {
      products.sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
    } else if (option == 'Sale') {
      products.sort((a, b) {
        if (a.salePrice > 0 && b.salePrice > 0) {
          return b.salePrice.compareTo(a.salePrice);
        } else if (a.salePrice > 0) {
          return -1;
        } else {
          return 1;
        }
      });
    } else {
      products.sort((a, b) => b.title.compareTo(a.title));
    }

  }

  void assignProducts(List<ProductModel> newProducts) {
    this.products.assignAll(newProducts);
    sortProducts('Name');
  }

}