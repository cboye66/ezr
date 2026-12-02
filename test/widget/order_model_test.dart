import 'dart:convert';

import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_fixtures.dart';

void main() {
  group('OrderModel.fromSnapshot — items deserialization', () {
    Map<String, dynamic> _baseSnapshot({required List<dynamic> items}) => {
          'id': '1',
          'userId': 'user-1',
          'docId': 'ER01010126-001',
          'deliveryAddress': null,
          'billingAddress': null,
          'paymentMethod': 'Cash-on-Delivery',
          'totalAmount': '10000',
          'taxCost': '0',
          'shippingCost': '0',
          'orderDate': '2026-01-01T00:00:00.000Z',
          'deliveryDate': null,
          'status': 'OrderStatus.pending',
          'billingAddressSameAsShipping': true,
          'currency': 'FCFA',
          'shopStatuses': {},
          'shopUserIds': {},
          'couponCode': null,
          'discountAmount': '0',
          'items': items,
        };

    test('parses items stored as JSON strings (legacy format)', () {
      final item = TestFixtures.cartItem(price: 2000, quantity: 2);
      final snapshot = _baseSnapshot(items: [jsonEncode(item.toJson())]);

      final order = OrderModel.fromSnapshot(snapshot);

      expect(order.items.length, 1);
      expect(order.items.first.price, 2000);
      expect(order.items.first.quantity, 2);
    });

    test('parses items stored as Maps (JSONB format)', () {
      final item = TestFixtures.cartItem(price: 3000, quantity: 1);
      final snapshot = _baseSnapshot(items: [item.toJson()]);

      final order = OrderModel.fromSnapshot(snapshot);

      expect(order.items.length, 1);
      expect(order.items.first.price, 3000);
    });

    test('parses variationId as empty string when missing', () {
      final itemMap = TestFixtures.cartItem().toJson()..remove('variationId');
      final snapshot = _baseSnapshot(items: [itemMap]);

      final order = OrderModel.fromSnapshot(snapshot);

      expect(order.items.first.variationId, '');
    });

    test('status defaults to pending for unknown string', () {
      final snapshot = _baseSnapshot(items: [])
        ..['status'] = 'OrderStatus.unknown_state';

      final order = OrderModel.fromSnapshot(snapshot);

      expect(order.status, OrderStatus.pending);
    });

    test('parses all known status values correctly', () {
      for (final entry in {
        'OrderStatus.delivered': OrderStatus.delivered,
        'OrderStatus.shipped': OrderStatus.shipped,
        'OrderStatus.processing': OrderStatus.processing,
        'OrderStatus.cancelled': OrderStatus.cancelled,
        'OrderStatus.pending': OrderStatus.pending,
      }.entries) {
        final snapshot = _baseSnapshot(items: [])..['status'] = entry.key;
        expect(OrderModel.fromSnapshot(snapshot).status, entry.value,
            reason: 'Status string: ${entry.key}');
      }
    });

    test('toMap/fromSnapshot round-trip preserves fields', () {
      final item = TestFixtures.cartItem(price: 999, quantity: 3);
      final snapshot = _baseSnapshot(items: [item.toJson()]);
      final order = OrderModel.fromSnapshot(snapshot);

      final map = order.toMap();
      // items are stored as plain maps in toMap — fromSnapshot must accept both
      final restored = OrderModel.fromSnapshot({...snapshot, 'items': map['items']});

      expect(restored.items.first.price, 999);
      expect(restored.items.first.quantity, 3);
      expect(restored.totalAmount, order.totalAmount);
    });
  });
}
