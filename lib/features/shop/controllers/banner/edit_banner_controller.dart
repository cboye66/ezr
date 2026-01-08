import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/banner/banner_controller.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_screens.dart';
import '../../models/banners/banner_model.dart';

class EditBannerController extends GetxController {
  static EditBannerController get instance => Get.find();

  final imageURL = ''.obs;
  final loading = false.obs;
  final isActive = false.obs;
  final targetScreen = ''.obs;
  final formKey = GlobalKey<FormState>();
  final repository = Get.put(BannerRepository());

  void init(BannerModel banner) {
    imageURL.value = banner.imageUrl;
    isActive.value = banner.active;
    targetScreen.value = banner.targetScreen;
  }

  void pickImage() async {
    final controller = Get.put(MediaController());
    List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();

    if (selectedImages != null && selectedImages.isNotEmpty) {
      ImageModel image = selectedImages.first;
      imageURL.value = image.url;
    }
  }

  Future<void> updateBanner(BannerModel banner) async {
    try {
      EasyRFullScreenLoader.popUpCircular();

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (banner.imageUrl != imageURL.value ||
          banner.targetScreen != targetScreen.value ||
          banner.active != isActive.value) {
        banner.imageUrl = imageURL.value;
        banner.targetScreen = targetScreen.value;
        banner.active = isActive.value;

        await repository.updateBanner(banner);
      }

      BannerController.instance.updateItemFromLists(banner);

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(
          title: 'Success', message: 'Banner updated successfully');
    } catch (e) {
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(
          title: 'Error', message: 'Failed to update banner');
    }
  }
}
