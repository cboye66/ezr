import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class FrontCategoryController extends GetxController{

  static FrontCategoryController get instance => Get.find();


  RxBool isLoading = false.obs;
  RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;

  final _categoryRepository = Get.put(CategoryRepository());

  @override
  void onInit() {
    fetchCategories();

    super.onInit();
  }


  void fetchCategories() async {
    try {
      isLoading.value = true;

      if (allCategories.isEmpty) {
        allCategories.assignAll(await _categoryRepository.getAllFrontCategories());
      }

      //featuredCategories.assignAll(allCategories.where((cat)=> cat.isFeatured).take(8).toList());
      featuredCategories.assignAll(allCategories.where((cat)=> cat.isFeatured && cat.parentId == null ).take(8).toList());

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

  Future<List<CategoryModel>> getSubCategories(String parentId) async {
    try {
      final subCategories = await _categoryRepository.getSubCategories(parentId);
      return subCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }

  Future<List<ProductModel>> getCategoryProducts({required String categoryId, int limit = 4}) async {
    try {
      final currency = ProfilesController.instance.preferredCurrency.value;
      final products = await _categoryRepository.getProductsForCategory(categoryId, limit: limit, currency: currency);
      return products;

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }
}