import 'package:easyriz/data/repositories/profile/profile_repository.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const _kCurrencyKey = 'guest_preferredCurrency';
const _kLanguageKey = 'guest_preferredLanguage';

class ProfilesController extends GetxController {

  static ProfilesController get instance => sl<ProfilesController>();

  RxBool loading = false.obs;
  RxString profileEmail = ''.obs;
  RxString preferredCurrency = EasyRCurrencies.defaultCurrency.obs;
  RxString preferredLanguage = 'en'.obs;
  Rx<ProfilesModel> profiles = ProfilesModel(userId: '').obs;

  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final statusMessageController = TextEditingController();

  SupabaseClient supabaseClient = sl();
  final _storage = GetStorage();
  final profilesRepository = Get.put(ProfilesRepository());

  void _applyLocale(String languageCode) {
    final locale = Locale(languageCode);
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      Get.updateLocale(locale);
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => Get.updateLocale(locale));
    }
  }

  @override
  void onInit() {
    fetchProfileDetails();
    // Re-fetch whenever Supabase signs in a user so profileEmail is always
    // populated after a login, regardless of timing with the BLoC layer.
    supabaseClient.auth.onAuthStateChange.listen((data) {
      if (data.event == AuthChangeEvent.signedIn) {
        fetchProfileDetails();
      } else if (data.event == AuthChangeEvent.signedOut) {
        clearProfile();
      }
    });
    super.onInit();
  }

  void clearProfile() {
    profiles.value = ProfilesModel(userId: '');
    profileEmail.value = '';
    profiles.refresh();
  }

  Future<ProfilesModel> fetchProfileDetails() async {
    try {
      loading.value = true;
      final user = supabaseClient.auth.currentUser;

      if (user == null) {
        // Anonymous — read from local storage, fall back to device locale for language
        final currency = _storage.read<String>(_kCurrencyKey) ?? EasyRCurrencies.defaultCurrency;
        final deviceLang = Get.deviceLocale?.languageCode ?? 'en';
        const supportedLangCodes = ['en', 'fr', 'af', 'sw', 'es', 'de', 'ha', 'ig', 'yo', 'zu', 'xh', 'sn', 'so', 'rw', 'ln', 'lns'];
        final supportedLang = supportedLangCodes.contains(deviceLang) ? deviceLang : 'en';
        final language = _storage.read<String>(_kLanguageKey) ?? supportedLang;
        preferredCurrency.value = currency;
        preferredLanguage.value = language;
        _applyLocale(language);
        loading.value = false;
        return ProfilesModel(userId: '');
      }

      final profiles = await profilesRepository.getProfiles();
      this.profiles.value = profiles;

      usernameController.text = profiles.username ?? '';
      statusMessageController.text = profiles.statusMessage ?? '';
      preferredCurrency.value = profiles.preferredCurrency;
      preferredLanguage.value = profiles.preferredLanguage;

      profileEmail.value = user.email ?? '';

      _applyLocale(profiles.preferredLanguage);

      loading.value = false;
      return profiles;
    } catch (e) {
      loading.value = false;
      EasyRLoggerHelper.error(e.toString());
      final ctx = Get.context;
      if (ctx != null) {
        EasyRLoaders.errorSnackBar(title: AppLocalizations.of(ctx)!.error, message: AppLocalizations.of(ctx)!.fetchDataError);
      }
      return ProfilesModel(userId: '');
    }
  }

  Future<void> updatePreferredCurrency(String currency, {bool silent = false}) async {
    preferredCurrency.value = currency;
    _storage.write(_kCurrencyKey, currency);
    try {
      if (supabaseClient.auth.currentUser != null) {
        await profilesRepository.updateProfileSpecificValue({'preferredCurrency': currency});
        profiles.value.preferredCurrency = currency;
      }
      if (!silent) {
        EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
      }
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    }
  }

  Future<void> updatePreferredLanguage(String languageCode, {bool silent = false}) async {
    preferredLanguage.value = languageCode;
    _storage.write(_kLanguageKey, languageCode);
    _applyLocale(languageCode);
    try {
      if (supabaseClient.auth.currentUser != null) {
        await profilesRepository.updateProfileSpecificValue({'preferredLanguage': languageCode});
        profiles.value.preferredLanguage = languageCode;
      }
      if (!silent) {
        EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
      }
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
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