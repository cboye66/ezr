import 'package:easyriz/data/repositories/category/category_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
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

class EditCategoryController extends GetxController {
  static EditCategoryController get instance => Get.find();

  final selectedParent = CategoryModel.empty().obs;
  final loading = false.obs;

  RxString imageURL = ''.obs;
  final isFeatured = false.obs;
  final name = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final SupabaseClient supabaseClient = sl();


  void init(CategoryModel category) {
    name.text = category.name;
    isFeatured.value = category.isFeatured;
    imageURL.value = category.image;
    // if(category.parentId != null) {
    //   final parents = CategoryController.instance.allItems.where((c) => c.id == category.parentId);
    //   if(parents.isNotEmpty) {
    //     selectedParent.value = parents.single;
    //   }
    // }
    final parents = CategoryController.instance.allItems
        .where((c) => c.id == category.parentId);
    if (parents.isNotEmpty) {
      selectedParent.value = parents.single;
    }
  }

  Future<void> updateCategory(CategoryModel category) async {
    try {
      EasyRFullScreenLoader.popUpCircular();
      final isConnected = await sl<NetworkManager>().isConnected();

      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      print('Make ${selectedParent.value.id}');
      category = CategoryModel(
        id: category.id,
        userId: supabaseClient.auth.currentUser!.id, 
        image: imageURL.value, name: name.text.trim(), isFeatured: isFeatured.value, 
        parentId: selectedParent.value.id == '' ? null : selectedParent.value.id, 
        createdAt: category.createdAt, updatedAt: DateTime.now());

      await CategoryRepository.instance.updateCategory(category);

      CategoryController.instance.updateItemFromLists(category);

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

    if (selectedImages != null && selectedImages.isNotEmpty) {
      ImageModel selectedImage = selectedImages.first;

      imageURL.value = selectedImage.url;
    }
  }

  void resetFields() {
    selectedParent(CategoryModel.empty());
    loading(false);
    isFeatured(false);
    name.clear();
    imageURL.value = '';
  }
}
