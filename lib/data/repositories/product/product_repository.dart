import 'package:easyriz/features/shop/models/products/product_category_model.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductRepository extends GetxController{
  // Repository methods here
  static ProductRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<ProductModel>> getFeaturedProducts() async {
    try {
      List<ProductModel> allProducts = [];
      final response = supabaseClient.from('products').select('*').eq('isFeatured', true).eq('userDeleted', false).limit(4).order('id', ascending: true).asStream();

      await for (final products in response) {
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
      }
      return allProducts;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching products: $e');
    }
  }

  Future<List<ProductModel>> getAllFeaturedProducts() async {
    try {
      List<ProductModel> allProducts = [];
      final response = supabaseClient.from('products').select('*').eq('isFeatured', true).eq('userDeleted', false).order('id', ascending: true).asStream();

      await for (final products in response) {
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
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
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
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
      final response = supabaseClient.from('products_categories').select('*').eq('userDeleted', false).order('id', ascending: true).asStream();

      await for (final productCategories in response) {
        productCategories.forEach((productCategory) => allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)));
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
      final response = supabaseClient.from('products_categories').select('*').eq('productId', productId).eq('userDeleted', false).order('id', ascending: true).asStream();

      await for (final productCategories in response) {
        productCategories.forEach((productCategory) => allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)));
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
      final response = supabaseClient.from('products_categories').select('*').eq('productId', productId).eq('userDeleted', false).order('id', ascending: true).asStream();

      await for (final productCategories in response) {
        productCategories.forEach((productCategory) => allProductCategories.add(ProductCategoryModel.fromSnapshot(productCategory)));
      }

      return allProductCategories;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching categories of product: $e');
    }    
  }

  Future<void> deleteProduct(String? productId) async {
    try {
      await deleteProductCategories(productId);
      await supabaseClient.from('products').delete().eq('id', productId ?? '');    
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
      await supabaseClient.from('products_categories').delete().eq('productId', productId).eq('categoryId', categoryId).eq('userDeleted', false);    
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
      await supabaseClient.from('products').update(product.toMap()).eq('id', product.id ?? '');
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateProductSpecificValue(id, Map<String, dynamic> data) async {
    try {
      await supabaseClient.from('products').update(data).eq('id', id );
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }    
  }

  Future<List<ProductModel>> getProductsForBrand({required String brandName, int limit = -1}) async {
    try {
      List<ProductModel> allProducts = [];
      final response = limit == -1 ? supabaseClient.from('products').select('*').eq('userDeleted', false).eq('brand->>name', brandName).order('id', ascending: true).asStream()
                                        : supabaseClient.from('products').select('*').eq('userDeleted', false).eq('brand->>name', brandName).order('id', ascending: true).limit(limit).asStream();
      await for (final products in response) {
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
      }
      return allProducts;    
    } catch(e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.toString();
    }  
  }

  Future<List<ProductModel>> getProductsForShop({required String shopOwner, int limit = -1}) async {
    try {
      List<ProductModel> allProducts = [];
      final response = limit == -1 ? supabaseClient.from('products').select('*').eq('userDeleted', false).eq('userId', shopOwner).order('id', ascending: true).asStream()
                                        : supabaseClient.from('products').select('*').eq('userId', shopOwner).order('id', ascending: true).limit(limit).asStream();
      await for (final products in response) {
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
      }
      return allProducts;    
    } catch(e) {
      EasyRLoggerHelper.error(e.toString());
      throw e.toString();
    }  
  }

  Future<List<ProductModel>> getFavouritesProducts(List<String> productIds) async {
    try {
      List<ProductModel> allProducts = [];
      final response = supabaseClient.from('products').select('*').eq('userDeleted', false).filter('id', 'in', productIds).order('id', ascending: true).asStream();

      await for (final products in response) {
        products.forEach((product) => allProducts.add(ProductModel.fromSnapshot(product)));
      }
      return allProducts;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching products: $e');
    }
  }
}