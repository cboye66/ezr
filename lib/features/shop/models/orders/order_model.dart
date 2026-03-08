import 'dart:convert' show json;

import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/formatters/formatter.dart';

class OrderModel {
  final String? id;
  final String userId;
  String docId;
  OrderStatus status;
  final double shippingCost;
  final double taxCost;
  AddressModel? deliveryAddress;
  AddressModel? billingAddress;
  final double totalAmount;
  final String? paymentMethod;
  final DateTime? orderDate;
  final List<CartItemModel> items;
  final DateTime? deliveryDate;
  final bool billingAddressSameAsShipping;

  OrderModel({
    this.id = '',
    required this.userId,
    this.docId = '',
    this.deliveryAddress,
    this.billingAddress,
    this.paymentMethod = 'Cash on Delivery',
    this.items = const [],
    required this.totalAmount,
    required this.taxCost,
    required this.shippingCost,
    required this.orderDate,
    required this.status, 
    this.deliveryDate,
    this.billingAddressSameAsShipping = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'docId': docId,
      'deliveryAddress': deliveryAddress?.toMap(),
      'billingAddress': billingAddress?.toMap(),
      'paymentMethod': paymentMethod,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'taxCost': taxCost,
      'shippingCost': shippingCost,
      'orderDate': orderDate?.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'status': status.toString(),
      'billingAddressSameAsShipping': billingAddressSameAsShipping
    };
  }

  static OrderModel empty() => OrderModel(userId: '', totalAmount: 0, taxCost: 0, shippingCost: 0, orderDate: DateTime.now(), status: OrderStatus.pending);

  String get orderStatusText => status == OrderStatus.delivered ? 'Delivered' 
    : status == OrderStatus.shipped ? 'Shipment on the way' 
    : status == OrderStatus.processing ? 'Processing' : 'Pending';
  

  String get formattedOrderDate => EasyRFormatter.formatDate(orderDate);
  String get formattedDeliveryDate => EasyRFormatter.formatDate(deliveryDate);

  factory OrderModel.fromSnapshot(Map<String, dynamic> data) {
    List<CartItemModel> orderItems = [];
    data['items'].forEach((item) => orderItems.add(CartItemModel.fromSnapshot(json.decode(item))));

    OrderStatus status = data['status'] == "Delivered" ? OrderStatus.delivered 
    : data['status'] == "Shipment on the way" ? OrderStatus.shipped 
    : data['status'] == "Processing" ? OrderStatus.processing : OrderStatus.pending;

    print(data['status'] + (data['deliveryDate'] !=null).toString() + status.toString());

    return OrderModel(
      id: data['id'].toString(),
      userId: data['userId'],
      docId: data['docId'],
      deliveryAddress: data['deliveryAddress'] == null ? null : AddressModel.fromSnapshot(data['deliveryAddress']),
      billingAddress: data['billingAddress'] == null ? null : AddressModel.fromSnapshot(data['billingAddress']),
      paymentMethod: data['paymentMethod'],
      //items: (data['items'] as List<dynamic>).map((itemData) => CartItemModel.fromSnapshot(json.decode(itemData))).toList()
      totalAmount: double.parse((data['totalAmount'] ?? 0.0).toString()),
      taxCost: double.parse((data['taxCost'] ?? 0.0).toString()),
      shippingCost: double.parse((data['shippingCost'] ?? 0.0).toString()),
      // orderDate: data['orderDate']?.toIso8601String(),
      // deliveryDate: data['deliveryDate']?.toIso8601String(),
      orderDate: data['orderDate'] != null ? DateTime.parse(data['orderDate']) : null,
      deliveryDate: data['deliveryDate'] != null ? DateTime.parse(data['deliveryDate']) : null,
      //deliveryDate: data['deliveryDate'] != null ? DateTime.parse(data['deliveryDate']) : null,
      status: status,
      billingAddressSameAsShipping: data['billingAddressSameAsShipping'] ?? false,
      items: orderItems,
    );
  } 
}
