import 'package:easyriz/data/abstracts/base_table_controller.dart';
import 'package:easyriz/data/repositories/order/order_repository.dart';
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

  sortById(int columnIndex, bool ascending) {
    sortByProperty(columnIndex, ascending,
        (OrderModel order) => order.docId.toLowerCase());
  }

  sortByItems(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.items.length);
  }

  sortByDate(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.orderDate);
  }

  sortByAmount(int columnIndex, bool ascending) {
    sortByProperty(
        columnIndex, ascending, (OrderModel order) => order.totalAmount);
  }

  sortByStatus(int columnIndex, bool ascending) {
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
    return await _orderRepository.getAllOrders();
  }

  Future<void> updateOrderStatus(
      OrderModel order, OrderStatus newStatus) async {
    try {
      statusLoader.value = true;
      order.status = newStatus;

      await _orderRepository.updateOrderSpecificValue(
          order.id!, {'status': newStatus.toString()});
      updateItemFromLists(order);
      orderStatus.value = newStatus;
      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.updateSuccess);
    } catch (e) {
      EasyRLoaders.warningSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.updateItemError );
    } finally {
      statusLoader.value = false;
    }
  }
}
