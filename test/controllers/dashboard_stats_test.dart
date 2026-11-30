import 'package:easyriz/features/shop/controllers/dashboard/dashboard_stats.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter_test/flutter_test.dart';

OrderModel _order({
  required double amount,
  required DateTime date,
  OrderStatus status = OrderStatus.delivered,
}) =>
    OrderModel(
      userId: 'u1',
      totalAmount: amount,
      taxCost: 0,
      shippingCost: 0,
      orderDate: date,
      status: status,
    );

// Pin "now" to 2026-11-15 for deterministic month bucketing.
final _now = DateTime(2026, 11, 15);
// thisMonth boundary = 2026-11-01
// lastMonth boundaries = 2026-10-01 .. 2026-10-31

void main() {
  group('computeDashboardStats — empty list', () {
    test('totalRevenue is 0', () {
      final s = computeDashboardStats([], _now);
      expect(s.totalRevenue, 0.0);
    });

    test('avgOrderValue is 0', () {
      final s = computeDashboardStats([], _now);
      expect(s.avgOrderValue, 0.0);
    });

    test('revenueDelta is NaN when no orders', () {
      final s = computeDashboardStats([], _now);
      expect(s.revenueDelta.isNaN, isTrue);
    });

    test('statusCounts is empty', () {
      final s = computeDashboardStats([], _now);
      expect(s.statusCounts, isEmpty);
    });
  });

  group('computeDashboardStats — revenue totals', () {
    test('sums totalRevenue across all orders', () {
      final orders = [
        _order(amount: 1000, date: DateTime(2026, 9, 1)),
        _order(amount: 2000, date: DateTime(2026, 10, 10)),
        _order(amount: 3000, date: DateTime(2026, 11, 5)),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.totalRevenue, 6000.0);
    });

    test('avgOrderValue is totalRevenue / count', () {
      final orders = [
        _order(amount: 1000, date: DateTime(2026, 11, 1)),
        _order(amount: 3000, date: DateTime(2026, 11, 2)),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.avgOrderValue, 2000.0);
    });
  });

  group('computeDashboardStats — month bucketing', () {
    test('order on first day of this month counts as thisMonth', () {
      final orders = [_order(amount: 500, date: DateTime(2026, 11, 1))];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueThisMonth, 500.0);
      expect(s.revenueLastMonth, 0.0);
    });

    test('order on last day of last month counts as lastMonth', () {
      final orders = [_order(amount: 400, date: DateTime(2026, 10, 31))];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueLastMonth, 400.0);
      expect(s.revenueThisMonth, 0.0);
    });

    test('order two months ago is excluded from both buckets', () {
      final orders = [_order(amount: 999, date: DateTime(2026, 9, 15))];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueThisMonth, 0.0);
      expect(s.revenueLastMonth, 0.0);
    });

    test('order with null date is excluded from month buckets but counts toward total', () {
      final order = OrderModel(
        userId: 'u1',
        totalAmount: 750,
        taxCost: 0,
        shippingCost: 0,
        orderDate: null,
        status: OrderStatus.pending,
      );
      final s = computeDashboardStats([order], _now);
      expect(s.totalRevenue, 750.0);
      expect(s.revenueThisMonth, 0.0);
      expect(s.revenueLastMonth, 0.0);
    });
  });

  group('computeDashboardStats — revenueDelta', () {
    test('is NaN when lastMonth revenue is zero', () {
      final orders = [_order(amount: 1000, date: DateTime(2026, 11, 5))];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueDelta.isNaN, isTrue);
    });

    test('is 0% when this and last month revenues are equal', () {
      final orders = [
        _order(amount: 1000, date: DateTime(2026, 11, 5)),
        _order(amount: 1000, date: DateTime(2026, 10, 10)),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueDelta, closeTo(0.0, 0.001));
    });

    test('is +100% when thisMonth is double lastMonth', () {
      final orders = [
        _order(amount: 2000, date: DateTime(2026, 11, 5)),
        _order(amount: 1000, date: DateTime(2026, 10, 10)),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueDelta, closeTo(100.0, 0.001));
    });

    test('is -50% when thisMonth is half of lastMonth', () {
      final orders = [
        _order(amount: 500, date: DateTime(2026, 11, 5)),
        _order(amount: 1000, date: DateTime(2026, 10, 10)),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.revenueDelta, closeTo(-50.0, 0.001));
    });
  });

  group('computeDashboardStats — status distribution', () {
    test('counts orders by status', () {
      final orders = [
        _order(amount: 100, date: _now, status: OrderStatus.pending),
        _order(amount: 100, date: _now, status: OrderStatus.pending),
        _order(amount: 100, date: _now, status: OrderStatus.delivered),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.statusCounts[OrderStatus.pending], 2);
      expect(s.statusCounts[OrderStatus.delivered], 1);
    });

    test('statusTotals sums amounts per status', () {
      final orders = [
        _order(amount: 300, date: _now, status: OrderStatus.shipped),
        _order(amount: 700, date: _now, status: OrderStatus.shipped),
      ];
      final s = computeDashboardStats(orders, _now);
      expect(s.statusTotals[OrderStatus.shipped], closeTo(1000.0, 0.001));
    });

    test('all OrderStatus values initialised to 0.0 in statusTotals', () {
      final s = computeDashboardStats([], _now);
      for (final status in OrderStatus.values) {
        expect(s.statusTotals.containsKey(status), isTrue);
        expect(s.statusTotals[status], 0.0);
      }
    });
  });
}
