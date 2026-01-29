import 'package:easyriz/features/shop/models/banners/banner_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<BannerModel>> getAllFrontBanners() async {
    try {
      List<BannerModel> allBanners = [];
      final response = supabaseClient
          .from('banners')
          .select('*')
          .order('id', ascending: true)
          .asStream();

      await for (final banners in response) {
        banners.forEach(
            (banner) => allBanners.add(BannerModel.fromSnapshot(banner)));
      }

      return allBanners;
    } catch (e) {
      throw Exception('Error fetching banners: $e');
    }
  }

  Future<List<BannerModel>> getAllBanners() async {
    try {
      List<BannerModel> allBanners = [];
      final response = supabaseClient
          .from('banners')
          .select('*')
          .eq('userId', supabaseClient.auth.currentUser!.id)
          .order('id', ascending: true)
          .asStream();

      await for (final banners in response) {
        banners.forEach(
            (banner) => allBanners.add(BannerModel.fromSnapshot(banner)));
      }

      return allBanners;
    } catch (e) {
      throw Exception('Error fetching banners: $e');
    }
  }

  Future<String> createBanner(BannerModel banner) async {
    try {
      final insertedRow = await supabaseClient
          .from('banners')
          .insert(banner.toMap())
          .select('id');
      return (insertedRow[0]['id']).toString();
    } catch (e) {
      throw Exception('Error creating banner: $e');
    }
  }

  Future<void> updateBanner(BannerModel banner) async {
    try {
      final result = await supabaseClient
          .from('banners')
          .update(banner.toMapForUpdate())
          .eq('id', int.parse(banner.id ?? '0'));

    } catch (e) {
      throw Exception('Error updating banner: $e');
    }
  }

  Future<void> deleteBanner(String id) async {
    try {
      await supabaseClient.from('banners').delete().eq('id', id);
    } catch (e) {
      throw Exception('Error deleting banner: $e');
    }
  }
}
