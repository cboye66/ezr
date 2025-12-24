// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProductModel {
  String id;
  int stock;
  String? sku;
  double price;
  String title;
  DateTime? date;
  double salePrice;
  String thumbnail;
  bool? isFeatured;
  //BrandModel? brand;
  String? categoryId;
  String productType;
  String? description;
  List<String>? images;
  int soldQuantity;
 //List<ProductAttributeModel> productAttributes;
 // List<ProductVariationModel> productVariations;

  ProductModel({
    required this.id,
    required this.stock,
    this.sku,
    required this.price,
    required this.title,
    this.date,
    required this.salePrice,
    required this.thumbnail,
    this.isFeatured,
   // this.brand,
    this.categoryId,
    required this.productType,
    this.description,
    this.images,
    required this.soldQuantity,
    //required this.productAttributes,
    //required this.productVariations,
  });

}
