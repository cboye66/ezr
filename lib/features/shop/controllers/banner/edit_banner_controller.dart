import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/shop/controllers/banner/banner_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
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
  final targetType = 'route'.obs;
  final targetIdController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final repository = Get.put(BannerRepository());

  void init(BannerModel banner) {
    imageURL.value = banner.imageUrl;
    isActive.value = banner.active;
    targetScreen.value = banner.targetScreen;
    targetType.value = banner.targetType;
    targetIdController.text = banner.targetId ?? '';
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

      final isConnected = await sl<NetworkManager>().isConnected();
      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (banner.imageUrl != imageURL.value ||
          banner.targetScreen != targetScreen.value ||
          banner.targetType != targetType.value ||
          banner.targetId != targetIdController.text.trim() ||
          banner.active != isActive.value) {

        banner.imageUrl = imageURL.value;
        banner.targetScreen = targetType.value == 'route' ? targetScreen.value : '';
        banner.targetType = targetType.value;
        banner.targetId = targetType.value != 'route' ? targetIdController.text.trim() : null;
        banner.active = isActive.value;
        banner.updatedAt = DateTime.now();

        await repository.updateBanner(banner);
      }

      BannerController.instance.updateItemFromLists(banner);

      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }
}
