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
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateBrandController extends GetxController {
  static CreateBrandController get instance => Get.find();

  final selectedParent = BrandModel.empty().obs;
  final loading = false.obs;

  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final List<CategoryModel> selectedCategories = <CategoryModel>[].obs;

  final SupabaseClient supabaseClient = sl();

  void toggleSelection(CategoryModel category) {
    if(selectedCategories.contains(category)) {
      selectedCategories.remove(category);
    } else {
      selectedCategories.add(category);
    }
  }



  Future<void> createBrand() async {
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

      final brand = BrandModel(
        id: '',
        userId: supabaseClient.auth.currentUser!.id,
        image: imageURL.value, 
        name: name.text.trim(), 
        createdAt: DateTime.now(), 
        isFeatured: isFeatured.value, 
        productsCount: 0 
      );

      brand.id = await BrandRepository.instance.createBrand(brand);

      if(selectedCategories.isNotEmpty) {
        if(brand.id!.isEmpty) throw 'Error storing relational data';

        for(var category in selectedCategories) {
          final brandCategory = BrandCategoryModel(brandId: brand.id!, categoryId: category.id!, createdAt: DateTime.now());
          brandCategory.id = await BrandRepository.instance.createBrandCategory(brandCategory);
        }

        brand.brandCategories ??= [];
        brand.brandCategories!.addAll(selectedCategories);
      }

      BrandController.instance.addItemToLists(brand);

      resetFields();

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.createSuccess);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.createItemError);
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

}