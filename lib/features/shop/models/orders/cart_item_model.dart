import 'package:easyriz/utils/constants/currencies.dart';

class CartItemModel {
  final String productId;
  final String title;
  int quantity;
  final double price;
  final String? image;
  final String variationId;
  String? brandName;
  String? businessName;
  String? shopUserId;
  String? categoryId;
  final Map<String, String>? selectedVariation;
  String currency;

  CartItemModel({
    required this.productId,
    required this.title,
    required this.quantity,
    this.price = 0.0,
    this.image,
    this.selectedVariation,
    this.brandName,
    this.businessName,
    this.shopUserId,
    this.categoryId,
    this.variationId = '',
    this.currency = EasyRCurrencies.defaultCurrency,
  });

  String get totalAmount => (price * quantity).toStringAsFixed(0);
  
  static CartItemModel empty() => CartItemModel(productId: '', title: '', quantity: 0);

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'title': title,
      'image': image,
      'quantity': quantity,
      'price': price,
      'variationId': variationId,
      'brandName': brandName,
      'businessName': businessName,
      'shopUserId': shopUserId,
      'categoryId': categoryId,
      'selectedVariation': selectedVariation,
      'currency': currency,
    };
  }

  factory CartItemModel.fromSnapshot(Map<String, dynamic> data) {
    return CartItemModel(
      productId: data['productId'].toString(),
      title: data['title'],
      image: data['image'],
      quantity: data['quantity'] ?? 0,
      price: double.parse((data['price'] ?? 0.0).toString()),
      variationId: data['variationId'] as String? ?? '',
      selectedVariation: data['selectedVariation'] != null ? Map<String, String>.from(data['selectedVariation']) : null,
      brandName: data['brandName'],
      businessName: data['businessName'],
      shopUserId: data['shopUserId'],
      categoryId: data['categoryId'],
      currency: data['currency'] ?? EasyRCurrencies.defaultCurrency,
    );
  }
}