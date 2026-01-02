import 'dart:convert';

import 'package:easyriz/utils/formatters/formatter.dart';
import 'package:fpdart/fpdart.dart';

class CategoryModel {

  String id;
  String name;
  String image;
  String? parentId;
  bool isFeatured;
  DateTime? createdAt;
  DateTime? updatedAt;


  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    this.parentId,
    this.isFeatured = false,
    this.createdAt,
    this.updatedAt,
  });

  static CategoryModel empty() => CategoryModel(id: '', name: '', image: '', isFeatured: false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'image': image,
      'parentId': parentId!.isNotEmpty ? parentId : null,
      'isFeatured': isFeatured,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'image': image,
      'parentId': parentId!.isNotEmpty ? parentId : null,
      'isFeatured': isFeatured,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory CategoryModel.fromSnapshot(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'].toString(),
      name: map['name'],
      image: map['image'],
      parentId: map['parentId']?.toString(),
      isFeatured: map['isFeatured'],
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : null,
      updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
    );
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  String toJson() => json.encode(toMap());


  factory CategoryModel.fromJson(String source) => CategoryModel.fromSnapshot(json.decode(source) as Map<String, dynamic>);
}
