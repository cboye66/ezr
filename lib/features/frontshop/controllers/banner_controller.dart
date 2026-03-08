
import 'package:easyriz/data/repositories/banners/banners_repository.dart';
import 'package:easyriz/features/shop/models/banners/banner_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class FrontBannerController extends GetxController {
  // Controller code here
  static FrontBannerController get instance => Get.find();

  final carouselCurrentIndex = 0.obs;

  RxBool isLoading = false.obs;
  RxList<BannerModel> allBanners = <BannerModel>[].obs;
  RxList<BannerModel> activeBanners = <BannerModel>[].obs;

  final _bannerRepository = Get.put(BannerRepository());

  @override
  void onInit() {
    fetchBanners();

    super.onInit();
  }

  void updatePageIndicator(int index) {
    carouselCurrentIndex.value = index;
  }

  void fetchBanners() async {
    try {
      isLoading.value = true;

      if (allBanners.isEmpty) {
        allBanners.assignAll(await _bannerRepository.getAllFrontBanners());
      }

      activeBanners.assignAll(allBanners.where((banner) => banner.active));
      //featuredCategories.assignAll(allCategories.where((cat)=> cat.isFeatured && cat.parentId != null ).take(8).toList());

    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
    } finally {
      isLoading.value = false;
    }
  }

}