import 'package:easyriz/features/shop/models/products/product_category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductRepository extends GetxController{
  // Repository methods here
  static ProductRepository get instance => Get.find();

  SupabaseClient get supabaseClient => sl();

  /// Returns user IDs of shops that are currently active.
  Future<List<String>> _activeShopUserIds() async {
    final rows = await supabaseClient
        .from('settings')
        .select('userId')
        .eq('isActive', true);
    return rows.map<String>((r) => r['userId'] as String).toList();
  }

  Future<List<ProductModel>> getFeaturedProducts({String? currency}) async {
    try {
      final activeIds = await _activeShopUserIds();
      if (activeIds.isEmpty) return [];
      List<ProductModel> allProducts = [];
      var query = supabaseClient.from('products').select('*').eq('isFeatured', true).eq('userDeleted', false).eq('visibility', 'published').filter('userId', 'in', activeIds);
      if (currency != null) query = query.eq('currency', currency);
      final response = query.limit(4).order('id', ascending: true).asStream();

      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<ProductModel>> getAllFeaturedProducts({String? currency}) async {
    try {
      final activeIds = await _activeShopUserIds();
      if (activeIds.isEmpty) return [];
      List<ProductModel> allProducts = [];
      var query = supabaseClient.from('products').select('*').eq('isFeatured', true).eq('userDeleted', false).eq('visibility', 'published').filter('userId', 'in', activeIds);
      if (currency != null) query = query.eq('currency', currency);
      final response = query.order('id', ascending: true).asStream();

      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error all fetching products: $e');
    }
  }

  Future<List<ProductModel>> getAllProducts() async {
    try {
      List<ProductModel> allProducts = [];
      User? user = supabaseClient.auth.currentUser;
      if(user == null ) {
        return allProducts;
      }
      final response = supabaseClient.from('products').select('*').eq('userId', user.id).eq('userDeleted', false).order('id', ascending: true).asStream();

      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<ProductCategoryModel>> getAllProductsCategories() async {
    try {
      List<ProductCategoryModel> allProductCategories = [];
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return allProductCategories;
      // Join via products to scope to the current user's products only
      final response = supabaseClient
          .from('products_categories')
          .select('*, products!inner(userId)')
          .eq('products.userId', userId)
          .order('id', ascending: true)
          .asStream();

      await for (final productCategories in response) {
        for (final productCategory in productCategories) { allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)); }
      }

      return allProductCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching product categories: $e');
    }
  }

  Future<List<ProductCategoryModel>> getAllProductCategories(String productId) async {
    try {
      List<ProductCategoryModel> allProductCategories = [];
      final response = supabaseClient.from('products_categories').select('*').eq('productId', productId).order('id', ascending: true).asStream();

      await for (final productCategories in response) {
        for (final productCategory in productCategories) { allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)); }
      }

      return allProductCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching product categories: $e');
    }
  }


  Future<List<ProductCategoryModel>> getCategoriesOfSpecificProduct(String productId) async {
    try {
      List<ProductCategoryModel> allProductCategories = [];
      final response = supabaseClient.from('products_categories').select('*').eq('productId', productId).order('id', ascending: true).asStream();

      await for (final productCategories in response) {
        for (final productCategory in productCategories) { allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)); }
      }

      return allProductCategories;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching categories of product: $e');
    }
  }

  Future<ProductModel?> fetchProductById(String productId) async {
    try {
      final rows = await supabaseClient
          .from('products')
          .select('*')
          .eq('id', productId)
          .eq('userDeleted', false)
          .eq('visibility', 'published')
          .limit(1);
      if (rows.isEmpty) return null;
      return ProductModel.fromSnapshot(rows.first);
    } catch (e) {
      EasyRLoggerHelper.error('fetchProductById: $e');
      return null;
    }
  }

  Future<void> deleteProduct(String? productId) async {    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw Exception('Not authenticated');
      await deleteProductCategories(productId);
      await supabaseClient.from('products').delete().eq('id', productId ?? '').eq('userId', userId);
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting products: $e');
    }
  }

  Future<void> deleteProductCategory(String? id) async {
    try {
      await supabaseClient.from('products_categories').delete().eq('id', id ?? '');    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting product category: $e');
    }
  }

  Future<void> removeProductCategory(String productId, String categoryId) async {
    try {
      await supabaseClient.from('products_categories').delete().eq('productId', productId).eq('categoryId', categoryId);    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting product category: $e');
    }
  }  

  Future<void> deleteProductCategories(String? productId) async {
    try {
      await supabaseClient.from('products_categories').delete().eq('productId', productId ?? '');    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting product categories: $e');
    }
  }  

  Future<String> createProduct(ProductModel product) async {
    try {
      final insertedRow = await supabaseClient.from('products').insert(product.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<String> createProductCategory(ProductCategoryModel productCategory) async {
    try {
      final insertedRow = await supabaseClient.from('products_categories').insert(productCategory.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateProduct(ProductModel product) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw 'Not authenticated';
      await supabaseClient
          .from('products')
          .update(product.toMap())
          .eq('id', product.id ?? '')
          .eq('userId', userId);
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateProductSpecificValue(String id, Map<String, dynamic> data) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw 'Not authenticated';
      await supabaseClient.from('products').update(data).eq('id', id).eq('userId', userId);
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<List<ProductModel>> getProductsForBrand({required String brandName, String? currency, int limit = -1}) async {
    try {
      List<ProductModel> allProducts = [];
      var query = supabaseClient.from('products').select('*').eq('userDeleted', false).eq('visibility', 'published').eq('brand->>name', brandName);
      if (currency != null) query = query.eq('currency', currency);
      final response = limit == -1 ? query.order('id', ascending: true).asStream()
                                   : query.order('id', ascending: true).limit(limit).asStream();
      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch(e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.toString();
    }
  }

  Future<List<ProductModel>> getProductsForShop({required String shopOwner, String? currency, int limit = -1}) async {
    try {
      // Check the shop is active before returning any products
      final shopRows = await supabaseClient.from('settings').select('isActive').eq('userId', shopOwner).limit(1);
      if (shopRows.isEmpty || shopRows.first['isActive'] != true) return [];

      List<ProductModel> allProducts = [];
      var query = supabaseClient.from('products').select('*').eq('userDeleted', false).eq('visibility', 'published').eq('userId', shopOwner);
      if (currency != null) query = query.eq('currency', currency);
      final response = limit == -1 ? query.order('id', ascending: true).asStream()
                                   : query.order('id', ascending: true).limit(limit).asStream();
      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch(e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.toString();
    }
  }

  Future<Map<String, int>> getShopProductCounts(List<String> userIds, {String? currency}) async {
    try {
      if (userIds.isEmpty) return {};
      // Only count products from active shops
      final activeRows = await supabaseClient.from('settings').select('userId').filter('userId', 'in', userIds).eq('isActive', true);
      final activeIds = activeRows.map<String>((r) => r['userId'] as String).toList();
      if (activeIds.isEmpty) return {};
      var query = supabaseClient
          .from('products')
          .select('userId')
          .filter('userId', 'in', activeIds)
          .eq('userDeleted', false)
          .eq('visibility', 'published');
      if (currency != null) query = query.eq('currency', currency);
      final rows = await query;
      final counts = <String, int>{};
      for (final row in rows) {
        final uid = row['userId'] as String;
        counts[uid] = (counts[uid] ?? 0) + 1;
      }
      return counts;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return {};
    }
  }

  Future<List<ProductModel>> getFavouritesProducts(List<String> productIds, {String? currency}) async {
    try {
      List<ProductModel> allProducts = [];
      var query = supabaseClient.from('products').select('*').eq('userDeleted', false).eq('visibility', 'published').filter('id', 'in', productIds);
      if (currency != null) query = query.eq('currency', currency);
      final response = query.order('id', ascending: true).asStream();

      await for (final products in response) {
        for (final product in products) { allProducts.add(ProductModel.fromSnapshot(product)); }
      }
      return allProducts;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching products: $e');
    }
  }
}