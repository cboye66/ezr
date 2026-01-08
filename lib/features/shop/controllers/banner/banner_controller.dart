import 'package:get/get.dart';

import '../../../../data/abstracts/base_table_controller.dart';
import '../../models/banners/banner_model.dart';
import '../../../../data/repositories/banners/banners_repository.dart';

class BannerController extends EasyRBaseController<BannerModel> {
  static BannerController get instance => Get.find();

  final _bannerRepository = Get.put(BannerRepository());

  @override
  Future<List<BannerModel>> fetchItems() async {
    return await _bannerRepository.getAllBanners();
  }

  @override
  Future<void> deleteItem(BannerModel item) async {
    await _bannerRepository.deleteBanner(item.id ?? '');
  }

  /// Method for formatting a route string
  String formatRoute(String route) {
    if (route.isEmpty) return '';
    String formatted = route.substring(1);

    formatted = formatted[0].toUpperCase() + formatted.substring(1);

    return formatted;
  }

  @override
  bool containsSearchQuery(BannerModel item, String query) {
    // final lowerCaseQuery = query.toLowerCase();
    // return item.targetScreen.toLowerCase().contains(lowerCaseQuery) ||
    //     item.imageUrl.toLowerCase().contains(lowerCaseQuery);

    return false;
  }
}
