import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class OrderRepository extends GetxController{
  // Repository methods here
  static OrderRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<OrderModel>> fetchUserOrders() async {
    try {
      
      List<OrderModel> allOrders = [];
      User? user = supabaseClient.auth.currentUser;
      if(user == null ) {
        return allOrders;
      }
      final response = supabaseClient.from('orders').select('*').eq('userId', user.id).order('id', ascending: true).asStream();

      await for (final orders in response) {
        orders.forEach((order) => allOrders.add(OrderModel.fromSnapshot(order)));
      }
      return allOrders;
      //return EasyRHelperFunctions.generateOrders(36);   
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching orders: $e');
    }
  }

  /// Returns all orders. Callers are responsible for applying role-based
  /// filtering (admin vs retailer). Supabase RLS should enforce a server-side
  /// policy that restricts this to authenticated admin users.
  Future<List<OrderModel>> getAllOrders() async {
    try {

      List<OrderModel> allOrders = [];
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return allOrders;
      final response = supabaseClient.from('orders').select('*').order('id', ascending: true).asStream();

      await for (final orders in response) {
        orders.forEach((order) => allOrders.add(OrderModel.fromSnapshot(order)));
      }
      return allOrders;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching orders: $e');
    }
  }

  /// Returns orders that contain at least one item from the shop identified
  /// by [shopUserId]. This filters server-side rather than fetching all orders.
  Future<List<OrderModel>> getOrdersContainingShopUser(String shopUserId) async {
    try {
      List<OrderModel> allOrders = [];
      // Filter orders where the shopUserIds JSONB contains the given userId
      final response = supabaseClient
          .from('orders')
          .select('*')
          .filter('shopUserIds', 'cs', '{"$shopUserId"}')
          .order('id', ascending: true)
          .asStream();
      await for (final orders in response) {
        orders.forEach((order) => allOrders.add(OrderModel.fromSnapshot(order)));
      }
      return allOrders;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      return getAllOrders();
    }
  }

  Future<void> deleteOrder(String? orderId) async {
    try {
      await supabaseClient.from('orders').delete().eq('id', orderId ?? '');    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error deleting orders: $e');
    }
  }

  Future<String> createOrder(OrderModel order) async {
    try {
      final insertedRow = await supabaseClient.from('orders').insert(order.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateOrder(OrderModel order) async {
    try {
      await supabaseClient.from('orders').update(order.toMap()).eq('id', order.id ?? '');
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateOrderSpecificValue(String orderId, Map<String, dynamic> data) async {
    try {
      await supabaseClient.from('orders').update(data).eq('id', orderId);
    } catch(error) {
      EasyRLoggerHelper.error(error.toString());
      throw error.toString();
    }
  }

  Future<OrderModel?> fetchOrderById(String orderId) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) return null;
      final rows = await supabaseClient
          .from('orders')
          .select('*')
          .eq('id', orderId)
          .eq('userId', userId)
          .limit(1);
      if (rows.isEmpty) return null;
      return OrderModel.fromSnapshot(rows.first);
    } catch (e) {
      EasyRLoggerHelper.error('fetchOrderById: $e');
      return null;
    }
  }
}