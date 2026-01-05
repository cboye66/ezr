import 'package:easyriz/utils/formatters/formatter.dart';

class ProductCategoryModel {

  String? id;
  final String productId;
  final String categoryId;
  DateTime? createdAt;

  ProductCategoryModel({
    this.id,
    required this.productId, 
    required this.categoryId,
    this.createdAt
  });

  static ProductCategoryModel empty() => ProductCategoryModel(id: '', productId: '', categoryId: '');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productId': productId,
      'categoryId': categoryId,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id,
      'productId': productId,
      'categoryId': categoryId,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory ProductCategoryModel.fromSnapshot(Map<String, dynamic> data) {
    return ProductCategoryModel(
      id: data['id'].toString(),
      productId: data['productId'].toString(),
      categoryId: data['categoryId'].toString(),
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
    );
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
}
