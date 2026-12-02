import 'dart:convert' show json;

import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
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
  final String currency;
  Map<String, OrderStatus> shopStatuses;
  // key = businessName, value = shopUserId — used to route FCM notifications to retailers
  Map<String, String> shopUserIds;
  final String? couponCode;
  final double discountAmount;

  OrderModel({
    this.id = '',
    required this.userId,
    this.docId = '',
    this.deliveryAddress,
    this.billingAddress,
    this.paymentMethod = 'Cash-on-Delivery',
    this.items = const [],
    required this.totalAmount,
    required this.taxCost,
    required this.shippingCost,
    required this.orderDate,
    required this.status,
    this.deliveryDate,
    this.billingAddressSameAsShipping = true,
    this.currency = EasyRCurrencies.defaultCurrency,
    Map<String, OrderStatus>? shopStatuses,
    Map<String, String>? shopUserIds,
    this.couponCode,
    this.discountAmount = 0.0,
  }) : shopStatuses = shopStatuses ?? {},
       shopUserIds = shopUserIds ?? {};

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
      'billingAddressSameAsShipping': billingAddressSameAsShipping,
      'currency': currency,
      'shopStatuses': shopStatuses.map((k, v) => MapEntry(k, v.toString())),
      'shopUserIds': shopUserIds,
      'couponCode': couponCode,
      'discountAmount': discountAmount,
    };
  }

  static OrderModel empty() => OrderModel(userId: '', totalAmount: 0, taxCost: 0, shippingCost: 0, orderDate: DateTime.now(), status: OrderStatus.pending);

  String get orderStatusText => status == OrderStatus.delivered ? 'Delivered'
    : status == OrderStatus.shipped ? 'Shipment on the way'
    : status == OrderStatus.processing ? 'Processing'
    : status == OrderStatus.cancelled ? 'Cancelled'
    : 'Pending';
  

  String get formattedOrderDate => EasyRFormatter.formatDate(orderDate);
  String get formattedDeliveryDate => EasyRFormatter.formatDate(deliveryDate);

  factory OrderModel.fromSnapshot(Map<String, dynamic> data) {
    List<CartItemModel> orderItems = [];
    data['items'].forEach((item) {
      final map = item is String ? json.decode(item) as Map<String, dynamic> : Map<String, dynamic>.from(item as Map);
      orderItems.add(CartItemModel.fromSnapshot(map));
    });

    OrderStatus status = _parseStatus(data['status'] as String?);

    final rawShopStatuses = data['shopStatuses'];
    Map<String, OrderStatus> shopStatuses = {};
    if (rawShopStatuses is Map) {
      shopStatuses = rawShopStatuses.map(
        (k, v) => MapEntry(k as String, _parseStatus(v as String?)),
      );
    }

    final rawShopUserIds = data['shopUserIds'];
    Map<String, String> shopUserIds = {};
    if (rawShopUserIds is Map) {
      shopUserIds = rawShopUserIds.map((k, v) => MapEntry(k as String, v as String));
    }

    return OrderModel(
      id: data['id'].toString(),
      userId: data['userId'],
      docId: data['docId'],
      deliveryAddress: data['deliveryAddress'] == null ? null : AddressModel.fromSnapshot(data['deliveryAddress']),
      billingAddress: data['billingAddress'] == null ? null : AddressModel.fromSnapshot(data['billingAddress']),
      paymentMethod: data['paymentMethod'],
      totalAmount: double.parse((data['totalAmount'] ?? 0.0).toString()),
      taxCost: double.parse((data['taxCost'] ?? 0.0).toString()),
      shippingCost: double.parse((data['shippingCost'] ?? 0.0).toString()),
      orderDate: data['orderDate'] != null ? DateTime.parse(data['orderDate']) : null,
      deliveryDate: data['deliveryDate'] != null ? DateTime.parse(data['deliveryDate']) : null,
      status: status,
      billingAddressSameAsShipping: data['billingAddressSameAsShipping'] ?? false,
      items: orderItems,
      currency: data['currency'] ?? EasyRCurrencies.defaultCurrency,
      shopStatuses: shopStatuses,
      shopUserIds: shopUserIds,
      couponCode: data['couponCode'] as String?,
      discountAmount: double.tryParse((data['discountAmount'] ?? 0).toString()) ?? 0.0,
    );
  }

  static OrderStatus _parseStatus(String? s) {
    switch (s) {
      case 'OrderStatus.delivered': return OrderStatus.delivered;
      case 'OrderStatus.shipped':   return OrderStatus.shipped;
      case 'OrderStatus.processing': return OrderStatus.processing;
      case 'OrderStatus.cancelled': return OrderStatus.cancelled;
      default: return OrderStatus.pending;
    }
  }
}
