import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/init_dependencies.dart';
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
        categories.forEach((category) => allCategories.add(CategoryModel.fromSnapshot(category)));
      }

      return allCategories;      
    } catch (e) {
      throw Exception('Error fetching front categories: $e');
    }
  }

  Future<List<CategoryModel>> getAllCategories() async {
    try {
      List<CategoryModel> allCategories = [];
      final response = supabaseClient.from('categories').select('*').eq('userId', supabaseClient.auth.currentUser!.id).order('id', ascending: true).asStream();

      await for (final categories in response) {
        categories.forEach((category) => allCategories.add(CategoryModel.fromSnapshot(category)));
      }

      return allCategories;      
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<void> deleteCategory(String id) async {
    try {
      await deleteBrandCategories(id);
      await deleteProductCategories(id);
      await supabaseClient.from('categories').delete().eq('id', id);    
    } catch (e) {
      throw Exception('Error deleting categories: $e');
    }
  }

  Future<void> deleteBrandCategories(String categoryId) async {
    try {
      await supabaseClient.from('brands_categories').delete().eq('categoryId', categoryId);    
    } catch (e) {
      throw Exception('Error deleting brand categories: $e');
    }
  } 

  Future<void> deleteProductCategories(String categoryId) async {
    try {
      await supabaseClient.from('products_categories').delete().eq('categoryId', categoryId);    
    } catch (e) {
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
      throw error.toString();
    }
  }

  Future<void> updateCategory(CategoryModel category) async {
    try {
      await supabaseClient.from('categories').update(category.toMapWithId()).eq('id', category.id!);
    } catch(error) {
      throw error.toString();
    }
  }
}