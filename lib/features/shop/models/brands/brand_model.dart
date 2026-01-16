// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/utils/formatters/formatter.dart';

class BrandModel {

  String? id;
  String userId;
  String name;
  String image;
  bool isFeatured;
  int? productsCount;
  DateTime? createdAt;
  DateTime? updatedAt;

  List<CategoryModel>? brandCategories;

  BrandModel({
    this.id,
    required this.userId,
    required this.name,
    required this.image,
    this.isFeatured = false,
    this.productsCount = 0,
    this.createdAt,
    this.updatedAt,
  });

  static BrandModel empty() => BrandModel(id: '', name: '', userId: '', image: '', isFeatured: false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'userId': userId,
      'image': image,
      'isFeatured': isFeatured,
      'productsCount': (productsCount ?? 0).toString(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id?.toString(),
      'userId': userId,
      'name': name,
      'image': image,
      'isFeatured': isFeatured,
      'productsCount': (productsCount ?? 0).toString(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory BrandModel.fromSnapshot(Map<String, dynamic> data) {
    return BrandModel(
      id: data['id'].toString(),
      userId: data['userId'],
      name: data['name'],
      image: data['image'],
      isFeatured: data['isFeatured'],
      productsCount: data['productsCount'],
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
      updatedAt: data['updatedAt'] != null ? DateTime.parse(data['updatedAt']) : null,
    );
  }
  
  factory BrandModel.fromProductSnapshot(Map<String, dynamic> data) {
    return BrandModel(
      id: data['id'].toString(),
      userId: data['userId'],
      name: data['name'],
      image: data['image'],
      isFeatured: data['isFeatured'],
      productsCount: int.parse(data['productsCount'] ?? 0),
      createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
      updatedAt: data['updatedAt'] != null ? DateTime.parse(data['updatedAt']) : null,
    );
  }  

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  String toJson() => json.encode(toMap());

  factory BrandModel.fromJson(String source) => BrandModel.fromSnapshot(json.decode(source) as Map<String, dynamic>);  
}
