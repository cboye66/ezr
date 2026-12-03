import 'package:easyriz/data/repositories/brand/brand_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/brand/brand_controller.dart';
import 'package:easyriz/features/shop/models/brands/brand_category_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditBrandController extends GetxController {
  static EditBrandController get instance => Get.find();

  final selectedParent = BrandModel.empty().obs;
  final loading = false.obs;

  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final repository = Get.put(BrandRepository());
  final List<CategoryModel> selectedCategories = <CategoryModel>[].obs;

  void toggleSelection(CategoryModel category) {
    if(selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }


  void init(BrandModel brand) {
    name.text = brand.name;
    isFeatured.value = brand.isFeatured;
    imageURL.value = brand.image;
    if(brand.brandCategories != null ) {
      selectedCategories.addAll(brand.brandCategories ?? []);
    }
  }



  Future<void> updateBrand(BrandModel brand) async {
    try {

      EasyRFullScreenLoader.popUpCircular();
      final isConnected = await sl<NetworkManager>().isConnected();

      if(!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if(!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      bool isBrandUpdated = false;
      if(brand.image != imageURL.value || brand.name != name.text.trim() || brand.isFeatured != isFeatured.value ) {
        isBrandUpdated = true;
        brand.image = imageURL.value;
        brand.name = name.text.trim();
        brand.isFeatured = isFeatured.value;
        await repository.updateBrand(brand);
      }

      if(selectedCategories.isNotEmpty) await updateBrandCategories(brand);

      if(isBrandUpdated) await updateBrandInProducts(brand);
      
      BrandController.instance.updateItemFromLists(brand);

      resetFields();

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

  void pickImage() async {
    final controller = Get.put(MediaController());

    List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();

    if(selectedImages != null && selectedImages.isNotEmpty) {
      ImageModel selectedImage = selectedImages.first;

      imageURL.value = selectedImage.url;
    }
  }

  void resetFields() {
    loading(false);
    isFeatured(false);
    name.clear();
    imageURL.value = '';
    selectedCategories.clear();
  }
  
  Future<void> updateBrandCategories(BrandModel brand) async {
    final brandCategories = await repository.getCategoriesOfSpecificBrand(brand.id!);

    final selectedCategoryIds = selectedCategories.map((e) => e.id);

    final categoriesToRemove = brandCategories.where((existing) => !selectedCategoryIds.contains(existing.categoryId)).toList();

    for( var categoryToRemove in categoriesToRemove ){
      await repository.deleteBrandCategory(categoryToRemove.id);
    }

    final categoriesToAdd = selectedCategories.where(
      (newCategory) => !brandCategories.any((existing) => existing.categoryId == newCategory.id)
    ).toList();

    for(var newCategory in categoriesToAdd){
      var brandCategory = BrandCategoryModel(id: '', brandId: brand.id!, categoryId: newCategory.id!, createdAt: DateTime.now());
      brandCategory.id = await repository.createBrandCategory(brandCategory);
    }

    brand.brandCategories!.assignAll(selectedCategories);
    BrandController.instance.updateItemFromLists(brand);
  }

  Future<void> updateBrandInProducts (BrandModel brand) async {

  }

}