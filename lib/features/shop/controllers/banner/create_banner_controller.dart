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
import 'package:easyriz/routes/app_screens.dart';
import 'package:easyriz/features/shop/models/banners/banner_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CreateBannerController extends GetxController {
  static CreateBannerController get instance => Get.find();

  final imageURL = ''.obs;
  final loading = false.obs;
  final isActive = false.obs;
  final RxString targetScreen = AppScreens.allAppScreensItems[0].obs;
  final RxString targetType = 'route'.obs;
  final targetIdController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final SupabaseClient supabaseClient = sl();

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

      final isConnected = await sl<NetworkManager>().isConnected();
      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      final newRecord = BannerModel(
        userId: supabaseClient.auth.currentUser!.id,
        active: isActive.value,
        imageUrl: imageURL.value,
        targetScreen: targetType.value == 'route' ? targetScreen.value : '',
        targetType: targetType.value,
        targetId: targetType.value != 'route' ? targetIdController.text.trim() : null,
        createdAt: DateTime.now()
      );

      newRecord.id = await BannerRepository.instance.createBanner(newRecord);

      BannerController.instance.addItemToLists(newRecord);

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.createSuccess);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.createItemError);
    }
  }
}
