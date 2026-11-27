import 'dart:convert';

import 'package:easyriz/features/shop/models/orders/cart_item_model.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

CartItemModel _cartItem(String bizName) => CartItemModel(
      productId: 'p1',
      title: 'Item',
      quantity: 2,
      price: 1000.0,
      businessName: bizName,
      currency: 'FCFA',
    );

Map<String, dynamic> _snapshotMap({
  String id = 'ord-1',
  String status = 'OrderStatus.pending',
  String currency = 'FCFA',
  Map<String, dynamic>? shopStatuses,
  List<CartItemModel>? items,
}) {
  final itemList = items ?? [_cartItem('ShopA'), _cartItem('ShopB')];
  return {
    'id': id,
    'userId': 'u1',
    'docId': '',
    'totalAmount': 2000.0,
    'taxCost': 0.0,
    'shippingCost': 0.0,
    'orderDate': '2024-06-01T00:00:00.000',
    'deliveryDate': null,
    'status': status,
    'currency': currency,
    'paymentMethod': 'Cash-on-Delivery',
    'billingAddressSameAsShipping': true,
    'deliveryAddress': null,
    'billingAddress': null,
    'items': itemList.map((i) => jsonEncode(i.toJson())).toList(),
    'shopStatuses': shopStatuses ?? {},
  };
}

OrderModel _order({
  OrderStatus status = OrderStatus.pending,
  Map<String, OrderStatus>? shopStatuses,
  String currency = 'FCFA',
}) =>
    OrderModel(
      id: 'ord-1',
      userId: 'u1',
      totalAmount: 2000.0,
      taxCost: 0.0,
      shippingCost: 0.0,
      orderDate: DateTime(2024, 6, 1),
      status: status,
      currency: currency,
      items: [_cartItem('ShopA'), _cartItem('ShopB')],
      shopStatuses: shopStatuses,
    );

void main() {
  group('OrderModel.empty()', () {
    test('creates order with zero amounts', () {
      final o = OrderModel.empty();
      expect(o.totalAmount, 0.0);
      expect(o.taxCost, 0.0);
      expect(o.shippingCost, 0.0);
    });
    test('status defaults to pending', () {
      expect(OrderModel.empty().status, OrderStatus.pending);
    });
    test('shopStatuses defaults to empty map', () {
      expect(OrderModel.empty().shopStatuses, isEmpty);
    });
  });

  group('OrderModel.orderStatusText', () {
    test('delivered', () {
      expect(_order(status: OrderStatus.delivered).orderStatusText, 'Delivered');
    });
    test('shipped', () {
      expect(_order(status: OrderStatus.shipped).orderStatusText, 'Shipment on the way');
    });
    test('processing', () {
      expect(_order(status: OrderStatus.processing).orderStatusText, 'Processing');
    });
    test('pending', () {
      expect(_order(status: OrderStatus.pending).orderStatusText, 'Pending');
    });
    test('cancelled falls back to Pending text', () {
      expect(_order(status: OrderStatus.cancelled).orderStatusText, 'Pending');
    });
  });

  group('OrderModel fromSnapshot', () {
    test('restores scalar fields', () {
      final map = _snapshotMap(status: 'OrderStatus.shipped', currency: 'EUR');
      final o = OrderModel.fromSnapshot(map);
      expect(o.id, 'ord-1');
      expect(o.userId, 'u1');
      expect(o.totalAmount, 2000.0);
      expect(o.status, OrderStatus.shipped);
      expect(o.currency, 'EUR');
    });

    test('defaults currency to FCFA when key absent', () {
      final map = _snapshotMap()..remove('currency');
      final o = OrderModel.fromSnapshot(map);
      expect(o.currency, EasyRCurrencies.defaultCurrency);
    });

    test('defaults shopStatuses to empty map when key absent', () {
      final map = _snapshotMap()..remove('shopStatuses');
      map['shopStatuses'] = null;
      // fromSnapshot guards with `is Map` check
      final o = OrderModel.fromSnapshot(map);
      expect(o.shopStatuses, isEmpty);
    });

    test('restores shopStatuses map', () {
      final map = _snapshotMap(shopStatuses: {
        'ShopA': 'OrderStatus.shipped',
        'ShopB': 'OrderStatus.delivered',
      });
      final o = OrderModel.fromSnapshot(map);
      expect(o.shopStatuses['ShopA'], OrderStatus.shipped);
      expect(o.shopStatuses['ShopB'], OrderStatus.delivered);
    });

    test('restores items list', () {
      final map = _snapshotMap();
      final o = OrderModel.fromSnapshot(map);
      expect(o.items.length, 2);
      expect(o.items.first.businessName, 'ShopA');
    });
  });

  group('OrderModel _parseStatus (via fromSnapshot)', () {
    void expectStatus(String raw, OrderStatus expected) {
      final o = OrderModel.fromSnapshot(_snapshotMap(status: raw));
      expect(o.status, expected);
    }

    test('parses delivered', () => expectStatus('OrderStatus.delivered', OrderStatus.delivered));
    test('parses shipped', () => expectStatus('OrderStatus.shipped', OrderStatus.shipped));
    test('parses processing', () => expectStatus('OrderStatus.processing', OrderStatus.processing));
    test('parses cancelled', () => expectStatus('OrderStatus.cancelled', OrderStatus.cancelled));
    test('defaults unknown to pending', () => expectStatus('garbage', OrderStatus.pending));
  });

  group('OrderModel.toMap', () {
    test('serializes shopStatuses as string values', () {
      final o = _order(shopStatuses: {
        'ShopA': OrderStatus.shipped,
        'ShopB': OrderStatus.delivered,
      });
      final map = o.toMap();
      final ss = map['shopStatuses'] as Map;
      expect(ss['ShopA'], 'OrderStatus.shipped');
      expect(ss['ShopB'], 'OrderStatus.delivered');
    });

    test('empty shopStatuses serializes to empty map', () {
      final map = _order().toMap();
      expect((map['shopStatuses'] as Map), isEmpty);
    });

    test('status is serialized as its toString', () {
      final map = _order(status: OrderStatus.delivered).toMap();
      expect(map['status'], 'OrderStatus.delivered');
    });

    test('currency is included in map', () {
      final map = _order(currency: 'EUR').toMap();
      expect(map['currency'], 'EUR');
    });
  });

  group('OrderModel.formattedOrderDate', () {
    test('returns date containing year', () {
      expect(_order().formattedOrderDate, contains('2024'));
    });
    test('returns date containing month', () {
      expect(_order().formattedOrderDate, contains('06'));
    });
  });
}
