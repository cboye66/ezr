import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/banner/banner_controller.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:easyriz/routes/app_screens.dart';
import 'package:easyriz/features/shop/models/banners/banner_model.dart';

class CreateBannerController extends GetxController {
  static CreateBannerController get instance => Get.find();

  final imageURL = ''.obs;
  final loading = false.obs;
  final isActive = false.obs;
  final RxString targetScreen = AppScreens.allAppScreensItems[0].obs;
  final formKey = GlobalKey<FormState>();

  void pickImage() async {
    final controller = Get.put(MediaController());
    List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();

    if (selectedImages != null && selectedImages.isNotEmpty) {
      ImageModel image = selectedImages.first;
      imageURL.value = image.url;
    }
  }

  Future<void> createBanner() async {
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

      final newRecord = BannerModel(
        id: '',
        active: isActive.value,
        imageUrl: imageURL.value,
        targetScreen: targetScreen.value,
      );

      newRecord.id = await BannerRepository.instance.createBanner(newRecord);

      BannerController.instance.addItemToLists(newRecord);

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(
          title: 'Congratulations', message: 'Banner created successfully');
    } catch (e) {
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(
          title: 'Oh Snap!',
          message: 'An error occurred while creating the banner');
    }
  }
}
