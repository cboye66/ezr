import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:get/get.dart';

class OrderController extends EasyRBaseController<OrderModel> {
  static OrderController get instance => Get.find();

  final _orderRepository = Get.put(OrderRepository());

  RxBool statusLoader = false.obs;
  var orderStatus = OrderStatus.delivered.obs;

  void sortById(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending,
        (OrderModel order) => order.docId.toLowerCase());
  }

  void sortByItems(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.items.length);
  }

  void sortByDate(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.orderDate);
  }

  void sortByAmount(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.totalAmount);
  }

  void sortByStatus(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.status.toString());
  }

  @override
  bool containsSearchQuery(OrderModel order, String query) {
    return order.id!.toLowerCase().contains(query.toLowerCase());
  }

  @override
  Future<void> deleteItem(OrderModel order) async {
    await _orderRepository.deleteOrder(order.id);
  }

  @override
  Future<List<OrderModel>> fetchItems() async {
    final allOrders = await _orderRepository.getAllOrders();
    final settings = SettingsController.instance.settings.value;
    final role = UserRole.fromString(settings.userRole);

    // Admins see all orders; editors/retailers see only orders containing
    // at least one item from their shop (matched by userId in shopUserIds).
    if (role == UserRole.admin) return allOrders;

    final myUserId = settings.userId.trim();
    if (myUserId.isEmpty) return [];

    return allOrders.where((order) =>
        order.shopUserIds.containsValue(myUserId) ||
        order.items.any((item) => item.shopUserId == myUserId)
    ).toList();
  }

  Future<void> updateOrderStatus(
      OrderModel order, OrderStatus newStatus) async {
    try {
      statusLoader.value = true;
      final settings = SettingsController.instance.settings.value;
      final role = UserRole.fromString(settings.userRole);

      if (role == UserRole.admin) {
        // Admin updates the global status
        order.status = newStatus;
        await _orderRepository.updateOrderSpecificValue(
            order.id!, {'status': newStatus.toString()});
      } else {
        // Retailer updates only their shop's entry in shopStatuses.
        // If shopStatuses is empty (old order), seed all shops from the global
        // status first, then overwrite the current retailer's entry.
        final businessName = settings.businessName.trim();
        if (businessName.isNotEmpty) {
          if (order.shopStatuses.isEmpty) {
            final allShops = order.items
                .map((i) => i.businessName?.trim() ?? '')
                .where((n) => n.isNotEmpty)
                .toSet();
            for (final shop in allShops) {
              order.shopStatuses[shop] = order.status;
            }
          }
          order.shopStatuses[businessName] = newStatus;
          await _orderRepository.updateOrderSpecificValue(order.id!, {
            'shopStatuses': order.shopStatuses.map((k, v) => MapEntry(k, v.toString())),
          });
        }
      }

      updateItemFromLists(order);
      orderStatus.value = newStatus;
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
    } catch (e) {
      EasyRLoaders.warningSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError);
    } finally {
      statusLoader.value = false;
    }
  }
}
