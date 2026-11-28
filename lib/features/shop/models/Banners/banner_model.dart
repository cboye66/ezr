import 'dart:convert';

import '../../../../utils/formatters/formatter.dart';

// import 'package:easyriz/utils/formatters/formatter.dart';

class BannerModel {
  String? id;
  String userId;
  String imageUrl;
  String targetScreen;
  // 'route' | 'shop' | 'product' — drives tap navigation
  String targetType;
  // shopUserId or productId when targetType is 'shop'/'product'
  String? targetId;
  bool active;
  DateTime? createdAt;
  DateTime? updatedAt;

  BannerModel({
    this.id,
    required this.userId,
    required this.imageUrl,
    required this.targetScreen,
    this.targetType = 'route',
    this.targetId,
    this.active = false,
    this.createdAt,
    this.updatedAt,
  });

  static BannerModel empty() =>
      BannerModel(id: '', imageUrl: '', userId: '', targetScreen: '', active: false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imageUrl': imageUrl,
      'userId': userId,
      'targetScreen': targetScreen,
      'targetType': targetType,
      'targetId': targetId,
      'active': active,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  Map<String, dynamic> toMapForUpdate() {
    return <String, dynamic>{
      'imageUrl': imageUrl,
      'userId': userId,
      'targetScreen': targetScreen,
      'targetType': targetType,
      'targetId': targetId,
      'active': active,
    };
  }

  Map<String, dynamic> toMapWithId() {
    return <String, dynamic>{
      'id': id,
      'imageUrl': imageUrl,
      'userId': userId,
      'targetScreen': targetScreen,
      'targetType': targetType,
      'targetId': targetId,
      'active': active,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory BannerModel.fromSnapshot(Map<String, dynamic> map) {
    return BannerModel(
      id: map['id'].toString(),
      imageUrl: map['imageUrl'],
      userId: map['userId'],
      targetScreen: map['targetScreen'],
      targetType: map['targetType'] ?? 'route',
      targetId: map['targetId'],
      active: map['active'],
      createdAt:
          map['createdAt'] != null ? DateTime.parse(map['createdAt']) : null,
      updatedAt:
          map['updatedAt'] != null ? DateTime.parse(map['updatedAt']) : null,
    );
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);

  String toJson() => json.encode(toMap());

  factory BannerModel.fromJson(String source) =>
      BannerModel.fromSnapshot(json.decode(source) as Map<String, dynamic>);
}
