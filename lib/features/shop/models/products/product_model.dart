// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/models/products/product_attribute_model.dart';
import 'package:easyriz/features/shop/models/products/product_variation_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/formatters/formatter.dart';

class ProductModel {
  String? id;
  int stock;
  String? sku;
  double price;
  String userId;
  String title;
  DateTime? createdAt;
  DateTime? updatedAt;
  double salePrice;
  String thumbnail;
  bool? isFeatured;
  BrandModel? brand;
  SettingsModel? shop;
  String? categoryId;
  String productType;
  String? description;
  List<String>? images;
  int soldQuantity;
  ProductVisibility visibility;
  List<ProductAttributeModel>? productAttributes;
  List<ProductVariationModel>? productVariations;
  String currency;
  double averageRating;
  int reviewCount;

  ProductModel({
    this.id,
    required this.stock,
    this.sku,
    required this.price,
    required this.title,
    required this.userId,
    this.createdAt,
    this.updatedAt,
    this.salePrice = 0.0,
    required this.thumbnail,
    this.isFeatured,
    this.brand,
    this.shop,
    this.categoryId,
    required this.productType,
    this.description,
    this.images,
    this.soldQuantity = 0,
    this.visibility = ProductVisibility.published,
    this.productAttributes,
    this.productVariations,
    this.currency = EasyRCurrencies.defaultCurrency,
    this.averageRating = 0.0,
    this.reviewCount = 0,
  });

  static ProductModel empty() => ProductModel(stock: 0, price: 0.0, title: '', userId: '', thumbnail: '', productType: '');

  Map<String, dynamic> toMap() {
    return <String, dynamic> {
      'stock': stock.toString(),
      'sku': sku ?? '',
      'price': price.toString(),
      'title': title,
      'userId': userId,
      'salePrice': salePrice.toString(),
      'thumbnail': thumbnail,
      'isFeatured': isFeatured,
      'categoryId': (categoryId ?? 0).toString(),
      'productType': productType,
      'description': description ?? '',
      'images': images ?? [],
      'brand': brand?.toMap(),
      'shop': shop?.toMap(),
      'soldQuantity': soldQuantity.toString(),
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'visibility': visibility.name,
      'productAttributes': productAttributes != null ? productAttributes!.map((e) => e.toMap()).toList() : [],
      'productVariations': productVariations != null ? productVariations!.map((e) => e.toMap()).toList() : [],
      'currency': currency,
      'averageRating': averageRating,
      'reviewCount': reviewCount,
    };
  }

  factory ProductModel.fromSnapshot(Map<String, dynamic> data) {
     
    try {
      List<String>? images = [];
      List<ProductAttributeModel> pas = [];
      List<ProductVariationModel> pvs = [];

      data['images'].forEach((image) => images.add(image));
      data['productAttributes'].forEach((item) => pas.add(ProductAttributeModel.fromMap(json.decode(item))));
      data['productVariations'].forEach((item) => pvs.add(ProductVariationModel.fromMap(json.decode(item))));

      final product = ProductModel(
        id: data['id'].toString(),
        stock: data['stock'],
        userId: data['userId'],
        sku: data['sku'] ?? '',
        price: double.parse((data['price'] ?? 0.0).toString()),
        title: data['title'],
        salePrice: double.parse((data['salePrice'] ?? 0.0).toString()),
        thumbnail: data['thumbnail'],
        isFeatured: data['isFeatured'],
        categoryId: data['categoryId'].toString(),
        productType: data['productType'],
        description: data['description'],
        soldQuantity: data['soldQuantity'],
        images: images,
        brand: BrandModel.fromProductSnapshot(data['brand']),
        shop: data['shop'] != null ? SettingsModel.fromSnapshot(data['shop']) : null,

        productAttributes: pas,
        productVariations: pvs,
        createdAt: data['createdAt'] != null ? DateTime.parse(data['createdAt']) : null,
        updatedAt: data['updatedAt'] != null ? DateTime.parse(data['updatedAt']) : null,
        currency: data['currency'] ?? EasyRCurrencies.defaultCurrency,
        averageRating: double.tryParse((data['averageRating'] ?? 0).toString()) ?? 0.0,
        reviewCount: int.tryParse((data['reviewCount'] ?? 0).toString()) ?? 0,
        visibility: ProductVisibility.values.firstWhere(
          (v) => v.name == (data['visibility'] ?? ''),
          orElse: () => ProductVisibility.published,
        ),
      );

      return product;
    } catch(e) {
      throw 'Error: ${e.toString()}';
    }
  }

  String get formattedCreatedAt => EasyRFormatter.formatDate(createdAt);
  String get formattedUpdatedAt => EasyRFormatter.formatDate(updatedAt);  
}
