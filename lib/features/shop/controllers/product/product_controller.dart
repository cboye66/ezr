import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/product/product_repository.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/features/shop/utils/product_stock.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:get/get.dart';

class ProductController extends EasyRBaseController<ProductModel> {

  static ProductController get instance => Get.find();

  static const int lowStockThreshold = kLowStockThreshold;

  final _productRepository = Get.put(ProductRepository());
  final categoryController = Get.put(CategoryController());

  List<ProductModel> get lowStockProducts =>
      allItems.where((p) => productIsLowStock(p)).toList();

  bool isLowStock(ProductModel p) => productIsLowStock(p);

  // @override
  // void onInit() async {
  //   super.onInit();
  //   // await Future.delayed(const Duration(seconds: 5));
  //   // Initialization code here
  //   fetchData();
  // }

  sortByName(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (ProductModel product) => product.title.toLowerCase());
  }

  sortByPrice(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (ProductModel product) => product.price);
  }

  sortByStock(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (ProductModel product) => product.stock);
  }

  sortBySoldItems(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending, (ProductModel product) => product.soldQuantity);
  }    


  @override
  bool containsSearchQuery(ProductModel product, String query) {
    return product.title.toLowerCase().contains(query.toLowerCase()) || 
      product.brand!.name.toLowerCase().contains(query.toLowerCase()) || 
      product.stock.toString().contains(query) || product.price.toString().contains(query);
  }
  
  @override
  Future<void> deleteItem(ProductModel product) async {
    await _productRepository.deleteProduct(product.id);
  }
  
  @override
  Future<List<ProductModel>> fetchItems() async {
    return await _productRepository.getAllProducts();
  }

  String getProductPrice(ProductModel product) {
    if(product.productType == ProductType.single.toString() || product.productVariations!.isEmpty) {
      return (product.salePrice > 0.0 ? product.salePrice : product.price).toString();
    } else {
      double smallestPrice = double.infinity;
      double largestPrice = 0.0;

      for(var variation in product.productVariations!) {
        double priceToConsider = variation.salePrice > 0.0 ? variation.salePrice : variation.price;

        if(priceToConsider < smallestPrice ) {
          smallestPrice = priceToConsider;
        }

        if(priceToConsider > largestPrice) {
          largestPrice = priceToConsider;
        }
      }

      if(smallestPrice.isEqual(largestPrice)) {
        return largestPrice.toString();
      } else {
        return '$smallestPrice - ${product.currency} $largestPrice';
      }
    }
  }

  String? calculateSalePercentage(double originalPrice, double? salePrice) {
    if(salePrice == null || salePrice <= 0.0) return null;
    if(originalPrice <= 0.0) return null;

    double percentage = ((originalPrice - salePrice) / originalPrice) * 100;
    return percentage.toStringAsFixed(0); 
  }

  String getProductStockTotal(ProductModel product) {
    return product.productType == ProductType.single.toString() ? product.stock.toString() 
      : product.productVariations!.fold<int>(0, (previousValue, element) => previousValue + element.stock).toString();
  }

  String getProductSoldQuantity(ProductModel product) {
    return product.productType == ProductType.single.toString() ? product.soldQuantity.toString()
      : product.productVariations!.fold<int>(0, (previousValue, element) => previousValue + element.soldQuantity).toString();
  }

  String getProductStockStatus(ProductModel product) {
    return product.stock > 0 ? 'In Stock' : 'Out of Stock';
  }

}