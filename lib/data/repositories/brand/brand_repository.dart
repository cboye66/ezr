import 'package:easyriz/features/shop/models/brands/brand_category_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BrandRepository extends GetxController{
  // Repository methods here
  static BrandRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<BrandModel>> getAllFrontBrands() async {
    try {
      List<BrandModel> allBrands = [];
      final response = supabaseClient.from('brands').select('*').order('id', ascending: true).asStream();

      await for (final brands in response) {
        brands.forEach((brand) => allBrands.add(BrandModel.fromSnapshot(brand)));
      }

      return allBrands;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching brands: $e');
    }
  }

  Future<List<BrandModel>> getAllBrands() async {
    try {
      List<BrandModel> allBrands = [];
      final response = supabaseClient.from('brands').select('*').eq('userId', supabaseClient.auth.currentUser!.id).order('id', ascending: true).asStream();

      await for (final brands in response) {
        brands.forEach((brand) => allBrands.add(BrandModel.fromSnapshot(brand)));
      }

      return allBrands;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching brands: $e');
    }
  }

  Future<List<BrandModel>> getBrandsForCategory(String categoryId) async {
    try {
      List<String> brandIds = [];
      final response = supabaseClient.from('brands_categories').select('brandId').eq('categoryId', categoryId).order('id', ascending: true);//.asStream();

      final bay = await response.asStream().first;
      // await for (final Ids in response) {
      //   Ids.forEach((Id) => brandIds.add(Id.toString()));
      // }
      bay.forEach((Id) => brandIds.add(Id['brandId'].toString()));  
      List<BrandModel> brands =[];

      final result = supabaseClient.from('brands').select('*').filter('id', 'in', brandIds).order('id', ascending: true).asStream();

      await for (final brandList in result) {
        brandList.forEach((brand) => brands.add(BrandModel.fromSnapshot(brand)));
      }

      return brands;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching brand categories: $e');
    }
  }

  Future<List<BrandCategoryModel>> getAllBrandCategories() async {
    try {
      List<BrandCategoryModel> allBrandCategories = [];
      final response = supabaseClient.from('brands_categories').select('*').order('id', ascending: true).asStream();

      await for (final brandCategories in response) {
        brandCategories.forEach((brandCategory) => allBrandCategories.add(BrandCategoryModel.fromSnapshot(brandCategory)));
      }

      return allBrandCategories;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching brand categories: $e');
    }
  }  

  Future<List<BrandCategoryModel>> getCategoriesOfSpecificBrand(String brandId) async {
    try {
      List<BrandCategoryModel> allBrandCategories = [];
      final response = supabaseClient.from('brands_categories').select('*').eq('brandId', brandId).order('id', ascending: true).asStream();

      await for (final brandCategories in response) {
        brandCategories.forEach((brandCategory) => allBrandCategories.add(BrandCategoryModel.fromSnapshot(brandCategory)));
      }

      return allBrandCategories;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching categories of brand: $e');
    }    
  }

  Future<void> deleteBrand(String? brandId) async {
    try {
      await deleteBrandCategories(brandId);
      User? user = supabaseClient.auth.currentUser;
      if(user == null ) {
        return;
      }
      await supabaseClient.from('brands').delete().eq('id', brandId ?? '').eq('userId', user.id);    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting brands: $e');
    }
  }

  Future<void> deleteBrandCategory(String? id) async {
    try {
      await supabaseClient.from('brands_categories').delete().eq('id', id ?? '');    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting brand category: $e');
    }
  }

  Future<void> deleteBrandCategories(String? brandId) async {
    try {
      await supabaseClient.from('brands_categories').delete().eq('brandId', brandId ?? '');    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting brand categories: $e');
    }
  }  

  Future<String> createBrand(BrandModel brand) async {
    try {
      final insertedRow = await supabaseClient.from('brands').insert(brand.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<String> createBrandCategory(BrandCategoryModel brandCategory) async {
    try {
      final insertedRow = await supabaseClient.from('brands_categories').insert(brandCategory.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateBrand(BrandModel brand) async {
    try {
      await supabaseClient.from('brands').update(brand.toMapWithId()).eq('id', brand.id ?? '');
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }
}