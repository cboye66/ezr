import 'package:get/get.dart';

class ProductVariationModel {
  final String id;
  String sku;
  Rx<String> image;
  String? description;
  double price;
  double salePrice;
  int stock;
  int soldQuantity;
  Map<String, String> attributeValues;

  ProductVariationModel({
    required this.id,
    this.sku = '',
    String image = '',
    this.description = '',
    this.price = 0.0,
    this.salePrice = 0.0,
    this.stock = 0,
    this.soldQuantity = 0,
    required this.attributeValues,
  }) : image = image.obs;

  static ProductVariationModel empty() => ProductVariationModel(id: '', attributeValues: {});

  Map<String, dynamic> toMap () {
    return {
      'id': id, 
      'sku': sku, 
      'image': image.value,
      'description': description,
      'price': price,
      'salePrice': salePrice,
      'stock': stock,
      'soldQuantity': 0,
      'attributeValues': attributeValues,
    };
  }

  factory ProductVariationModel.fromMap(Map<String, dynamic> data) {
    
    return ProductVariationModel(
      id: data['id'],//.toString(),
      stock: data['stock'] ?? 0,
      image: data['image'],
      sku: data['sku'],
      price: double.parse((data['price'] ?? 0.0).toString()),
      salePrice: double.parse((data['salePrice'] ?? 0.0).toString()),
      description: data['description'] ?? '',
      soldQuantity: data['soldQuantity'] ?? 0,
      attributeValues: Map<String, String>.from(data['attributeValues']),
    );
  }

}