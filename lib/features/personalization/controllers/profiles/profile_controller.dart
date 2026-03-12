import 'package:easyriz/data/repositories/profile/profile_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilesController extends GetxController {

  static ProfilesController get instance => sl<ProfilesController>();

  RxBool loading = false.obs;
  RxString profileEmail = ''.obs;
  Rx<ProfilesModel> profiles = ProfilesModel(userId: '').obs;

  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final statusMessageController = TextEditingController();

  SupabaseClient supabaseClient = sl();

  final profilesRepository = Get.put(ProfilesRepository());

  @override
  void onInit() {
    fetchProfileDetails();
    super.onInit();
  }

  Future<ProfilesModel> fetchProfileDetails() async {
    try {
      loading.value = true;
      final profiles = await profilesRepository.getProfiles();
      this.profiles.value = profiles;

      usernameController.text = profiles.username ?? '';
      statusMessageController.text = profiles.statusMessage ?? '';

      profileEmail.value = supabaseClient.auth.currentUser?.email ?? '';

      loading.value = false;
      return profiles;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return ProfilesModel(userId: '');
    }
  }

  void updateProfileImage() async {
    try {
      loading.value = true;
      final controller = Get.put(MediaController());
      List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();
      if(selectedImages !=null && selectedImages.isNotEmpty) {
        ImageModel selectedImage = selectedImages.first;

        await profilesRepository.updateProfileSpecificValue({'profileImage': selectedImage.url});
        profiles.value.profileImage = selectedImage.url;
        profiles.refresh();
        EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
      }

      loading.value = false;
    } catch (e) {
      loading.value = false;
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

  void updateProfileInformation() async {
    try {
      loading.value = true;

      final isConnected = await sl<NetworkManager>().isConnected();
      if(!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if(!formKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      profiles.value.username = usernameController.text.trim();
      profiles.value.statusMessage = statusMessageController.text.trim();

      Map<String, dynamic> profile = {
        "username": profiles.value.username,
        "statusMessage": profiles.value.statusMessage,
      };
      await profilesRepository.updateProfileSpecificValue(profile);

      profiles.refresh();

      loading.value = false;
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      loading.value = false;
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

}