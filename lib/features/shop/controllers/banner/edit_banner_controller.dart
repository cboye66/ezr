import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/banner/banner_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
      print('=== UPDATE BANNER STARTED ===');
      print('Banner ID: ${banner.id}');
      print('Current imageURL: ${banner.imageUrl}');
      print('New imageURL: ${imageURL.value}');
      print('Current targetScreen: ${banner.targetScreen}');
      print('New targetScreen: ${targetScreen.value}');
      print('Current active: ${banner.active}');
      print('New active: ${isActive.value}');

      EasyRFullScreenLoader.popUpCircular();

      final isConnected = await sl<NetworkManager>().isConnected();
      if (!isConnected) {
        print('No network connection');
        EasyRFullScreenLoader.stopLoading();
        return;
      }
      print('Network connected');

      // Skip form validation since there are no input fields to validate
      // if (!formKey.currentState!.validate()) {
      //   print('Form validation failed');
      //   EasyRFullScreenLoader.stopLoading();
      //   return;
      // }
      print('Form validated (skipped)');

      if (banner.imageUrl != imageURL.value ||
          banner.targetScreen != targetScreen.value ||
          banner.active != isActive.value) {
        print('Changes detected, updating...');

        banner.imageUrl = imageURL.value;
        banner.targetScreen = targetScreen.value;
        banner.active = isActive.value;

        print('About to call repository.updateBanner');
        await repository.updateBanner(banner);
        print('Repository update completed');
      } else {
        print('No changes detected');
      }

      print('Updating controller lists');
      BannerController.instance.updateItemFromLists(banner);

      EasyRFullScreenLoader.stopLoading();
      print('=== UPDATE BANNER SUCCESS ===');

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
    } catch (e, stackTrace) {
      print('=== UPDATE BANNER ERROR ===');
      print('Error: $e');
      print('StackTrace: $stackTrace');
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }
}
