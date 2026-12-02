import 'package:easyriz/data/repositories/setting/setting_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsController extends GetxController {

  static SettingsController get instance => sl<SettingsController>();

  RxBool loading = false.obs;
  Rx<SettingsModel> settings = SettingsModel(userId: '').obs;
  RxString selectedCurrency = EasyRCurrencies.defaultCurrency.obs;
  RxBool shopIsActive = true.obs;

  final formKey = GlobalKey<FormState>();
  final businessNameController = TextEditingController();
  final deliveryLocationsController = TextEditingController();
  final taxController = TextEditingController();
  final shippingController = TextEditingController();
  final freeShippingThresholdController = TextEditingController();

  final settingsRepository = Get.put(SettingsRepository());
  final _supabaseClient = sl<SupabaseClient>();

  @override
  void onInit() {
    fetchSettingDetails();
    _supabaseClient.auth.onAuthStateChange.listen((data) {
      if (data.event == AuthChangeEvent.signedIn) {
        fetchSettingDetails();
      } else if (data.event == AuthChangeEvent.signedOut) {
        clearSettings();
      }
    });
    super.onInit();
  }

  void clearSettings() {
    settings.value = SettingsModel(userId: '');
    settings.refresh();
  }

  Future<SettingsModel> fetchSettingDetails() async {    try {
      loading.value = true;

      final primeSettings = await settingsRepository.getSettings();

      settings.value = primeSettings;
      settings.refresh();

      businessNameController.text = primeSettings.businessName;
      deliveryLocationsController.text = primeSettings.deliveryLocations;
      taxController.text = primeSettings.taxRate.toString();
      shippingController.text = primeSettings.shippingCost.toString();
      freeShippingThresholdController.text = primeSettings.freeShippingThreshold == null ? ''
        : primeSettings.freeShippingThreshold.toString();
      selectedCurrency.value = primeSettings.currency;
      shopIsActive.value = primeSettings.isActive;

      loading.value = false;
      return primeSettings;
    } catch (e) {
      loading.value = false;
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return SettingsModel(userId: '');
    }
  }

  void updateBusinessLogo() async {
    try {
      loading.value = true;
      final controller = Get.put(MediaController());
      List<ImageModel>? selectedImages = await controller.selectImagesFromMedia();
      if(selectedImages !=null && selectedImages.isNotEmpty) {
        ImageModel selectedImage = selectedImages.first;

        await settingsRepository.updateSettingSpecificValue({'businessLogo': selectedImage.url});
        settings.value.businessLogo = selectedImage.url;
        settings.refresh();
        EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
      }

      loading.value = false;
    } catch (e) {
      loading.value = false;
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

  void updateSettingInformation() async {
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

      settings.value.businessName = businessNameController.text.trim();
      settings.value.deliveryLocations = deliveryLocationsController.text.trim();
      settings.value.taxRate = double.tryParse(taxController.text.trim()) ?? 0.0;
      settings.value.shippingCost = double.tryParse(shippingController.text.trim()) ?? 0.0;
      settings.value.freeShippingThreshold = double.tryParse(freeShippingThresholdController.text.trim()) ?? 0.0;
      settings.value.currency = selectedCurrency.value;

      Map<String, dynamic> setting = {
        "businessName": settings.value.businessName,
        "deliveryLocations": settings.value.deliveryLocations,
        "taxRate": settings.value.taxRate,
        "shippingCost": settings.value.shippingCost,
        "freeShippingThreshold": settings.value.freeShippingThreshold,
        "currency": settings.value.currency,
      };
      await settingsRepository.updateSettingSpecificValue(setting);

      settings.refresh();

      loading.value = false;
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);

    } catch (e) {
      loading.value = false;
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

  /// Admin-only: toggle a retailer's shop active state.
  Future<void> toggleShopActive(String userId, bool value) async {
    try {
      await settingsRepository.setShopActive(userId, value);
      settings.value.isActive = value;
      shopIsActive.value = value;
      settings.refresh();
      EasyRLoaders.successSnackBar(
        title: AppLocalizations.of(Get.context!)!.success,
        message: AppLocalizations.of(Get.context!)!.updateSuccess,
      );
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(
        title: AppLocalizations.of(Get.context!)!.error,
        message: AppLocalizations.of(Get.context!)!.updateItemError,
      );
    }
  }

}