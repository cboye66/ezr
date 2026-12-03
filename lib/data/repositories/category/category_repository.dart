import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CategoryRepository extends GetxController{
  // Repository methods here
  static CategoryRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<CategoryModel>> getAllFrontCategories() async {
    try {
      List<CategoryModel> allCategories = [];
      final response = supabaseClient.from('categories').select('*').order('id', ascending: true).asStream();

      await for (final categories in response) {
        for (final category in categories) { allCategories.add(CategoryModel.fromSnapshot(category)); }
      }

      return allCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching front categories: $e');
    }
  }


  Future<List<ProductModel>> getProductsForCategory(String categoryId, {int limit = 10, String? currency}) async {
    try {
      List<String> productIds = [];
      final response = supabaseClient.from('products_categories').select('productId').eq('categoryId', categoryId).order('id', ascending: true);

      final bay = await response.asStream().first;
      for (final id in bay) { productIds.add(id['productId'].toString()); }

      List<ProductModel> products = [];
      var query = supabaseClient.from('products').select('*').filter('id', 'in', productIds).eq('userDeleted', false);
      if (currency != null) query = query.eq('currency', currency);
      final result = limit == -1
          ? query.order('id', ascending: true).asStream()
          : query.order('id', ascending: true).limit(limit).asStream();

      await for (final productList in result) {
        for (final product in productList) { products.add(ProductModel.fromSnapshot(product)); }
      }

      return products;
    } catch (e) {
      EasyRLoggerHelper.error('Error fetching products for category: $e');
      throw Exception('Error fetching products for category: $e');
    }
  }

  Future<List<CategoryModel>> getAllCategories() async {
    try {
      List<CategoryModel> allCategories = [];

      final response = supabaseClient.from('categories').select('*').order('id', ascending: true).asStream();

      await for (final categories in response) {
        for (final category in categories) { allCategories.add(CategoryModel.fromSnapshot(category)); }
      }

      return allCategories;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      await deleteBrandCategories(id);
      await deleteProductCategories(id);
      await supabaseClient.from('categories').delete().eq('id', id);    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting categories: $e');
    }
  }

  Future<void> deleteBrandCategories(String categoryId) async {
    try {
      await supabaseClient.from('brands_categories').delete().eq('categoryId', categoryId);    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting brand categories: $e');
    }
  } 

  Future<void> deleteProductCategories(String categoryId) async {
    try {
      await supabaseClient.from('products_categories').delete().eq('categoryId', categoryId);    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting brand categories: $e');
    }
  }

  Future<String> createCategory(CategoryModel category) async {
    try {
      final insertedRow = await supabaseClient.from('categories').insert(category.toMap()).select('id');
      // final insertedRow = await supabaseClient.from('categories').insert({
      //   'name': category.name,
      //   'image': category.image,
      //   'parentId': category.parentId != '' ? category.parentId : null,
      //   'isFeatured': category.isFeatured,
      //   'createdAt': category.createdAt?.toIso8601String(),
      //   'updatedAt': category.updatedAt?.toIso8601String(),
      // }).select('id');
      
      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateCategory(CategoryModel category) async {
    try {
      await supabaseClient.from('categories').update(category.toMapWithId()).eq('id', category.id!);
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<List<CategoryModel>> getSubCategories(String parentId) async {
    try {
      List<CategoryModel> allCategories = [];
      final response = supabaseClient.from('categories').select('*').eq('parentId', parentId).order('id', ascending: true).asStream();

      await for (final categories in response) {
        for (final category in categories) { allCategories.add(CategoryModel.fromSnapshot(category)); }
      }

      return allCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching categories: $e');
    }
  }
}