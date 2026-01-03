import 'package:easyriz/utils/formatters/formatter.dart';

class BrandCategoryModel {

  String? id;
  final String brandId;
  final String categoryId;
  DateTime? createdAt;

  BrandCategoryModel({
    this.id,
    required this.brandId, 
    required this.categoryId,
    this.createdAt
  });

  static BrandCategoryModel empty() => BrandCategoryModel(id: '', brandId: '', categoryId: '');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brandId': brandId,
      'categoryId': categoryId,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id,
      'brandId': brandId,
      'categoryId': categoryId,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  factory BrandCategoryModel.fromSnapshot(Map<String, dynamic> data) {
    return BrandCategoryModel(
      id: data['id'].toString(),
      brandId: data['brandId'].toString(),
      categoryId: data['categoryId'].toString(),
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
    );
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
}
