import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';

class OrderModel {
  final String id;
  final String userId;
  String docId;
  AddressModel? deliveryAddress;
  final double totalAmount;
  final String? paymentMethod;
  final DateTime orderDate;
  final List<CartItemModel> items;
  final DateTime? deliveryDate;
  OrderStatus status;

  OrderModel({
    required this.id,
    this.userId = '',
    this.docId = '',
    this.deliveryAddress,
    this.paymentMethod = 'paypal',
    this.items = const [],
    required this.totalAmount,
    required this.orderDate,
    required this.status, 
    this.deliveryDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'docId': docId,
      'deliveryAddress': deliveryAddress?.toJson(),
      'paymentMethod': paymentMethod,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'deliveryDate': deliveryDate,
      'status': status,
    };
  }

  String get formattedOrderDate => EasyRHelperFunctions.getFormattedDate(orderDate);

  String get formattedDeliveryDate => deliveryDate != null ? EasyRHelperFunctions.getFormattedDate(deliveryDate!) : '';

}

class AddressModel {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String country;

  AddressModel({required this.street, required this.city, required this.state, required this.zipCode, required this.country});

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'country': country,
    };
  }
}

class CartItemModel {
  final String productId;
  final String name;
  final int quantity;
  final double price;
  final String? image;
  final Map<String, String>? selectedVariation;

  CartItemModel({required this.productId, required this.name, required this.quantity, required this.price, this.image, this.selectedVariation});

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'image': image,
      'quantity': quantity,
      'price': price,
    };
  }
}
