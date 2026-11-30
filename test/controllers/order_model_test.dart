import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

OrderModel _makeOrder(OrderStatus status) => OrderModel(
      userId: 'u1',
      totalAmount: 10.0,
      taxCost: 0,
      shippingCost: 0,
      orderDate: DateTime(2026, 1, 1),
      status: status,
    );

void main() {
  group('OrderModel.orderStatusText', () {
    test('delivered → Delivered', () {
      expect(_makeOrder(OrderStatus.delivered).orderStatusText, 'Delivered');
    });

    test('shipped → Shipment on the way', () {
      expect(_makeOrder(OrderStatus.shipped).orderStatusText, 'Shipment on the way');
    });

    test('processing → Processing', () {
      expect(_makeOrder(OrderStatus.processing).orderStatusText, 'Processing');
    });

    test('cancelled → Cancelled', () {
      expect(_makeOrder(OrderStatus.cancelled).orderStatusText, 'Cancelled');
    });

    test('pending → Pending', () {
      expect(_makeOrder(OrderStatus.pending).orderStatusText, 'Pending');
    });
  });
}
