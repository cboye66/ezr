import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/utils/constants/enums.dart';

class DashboardStats {
  final double totalRevenue;
  final double avgOrderValue;
  final double revenueThisMonth;
  final double revenueLastMonth;
  final double revenueDelta;
  final Map<OrderStatus, int> statusCounts;
  final Map<OrderStatus, double> statusTotals;

  const DashboardStats({
    required this.totalRevenue,
    required this.avgOrderValue,
    required this.revenueThisMonth,
    required this.revenueLastMonth,
    required this.revenueDelta,
    required this.statusCounts,
    required this.statusTotals,
  });
}

DashboardStats computeDashboardStats(List<OrderModel> orders, DateTime now) {
  final thisMonth = DateTime(now.year, now.month);
  final lastMonthStart = DateTime(now.year, now.month - 1);
  final lastMonthEnd = thisMonth;

  double revenue = 0;
  double thisMonthRevenue = 0;
  double lastMonthRevenue = 0;
  final statusCounts = <OrderStatus, int>{};
  final statusTotals = <OrderStatus, double>{
    for (var s in OrderStatus.values) s: 0.0,
  };

  for (final order in orders) {
    revenue += order.totalAmount;
    statusCounts[order.status] = (statusCounts[order.status] ?? 0) + 1;
    statusTotals[order.status] =
        (statusTotals[order.status] ?? 0) + order.totalAmount;

    final date = order.orderDate;
    if (date != null) {
      if (!date.isBefore(thisMonth)) {
        thisMonthRevenue += order.totalAmount;
      } else if (!date.isBefore(lastMonthStart) &&
          date.isBefore(lastMonthEnd)) {
        lastMonthRevenue += order.totalAmount;
      }
    }
  }

  final avg = orders.isEmpty ? 0.0 : revenue / orders.length;
  final delta = lastMonthRevenue == 0
      ? double.nan
      : (thisMonthRevenue - lastMonthRevenue) / lastMonthRevenue * 100;

  return DashboardStats(
    totalRevenue: revenue,
    avgOrderValue: avg,
    revenueThisMonth: thisMonthRevenue,
    revenueLastMonth: lastMonthRevenue,
    revenueDelta: delta,
    statusCounts: statusCounts,
    statusTotals: statusTotals,
  );
}
