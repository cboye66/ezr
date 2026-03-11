import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserRepository extends GetxController{
  // Repository methods here
  static UserRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<List<UserModel>> getAllUsers() async {
    try {
      ////////////////////////////////////////
      List<OrderModel> allOrders = [];
      final response = supabaseClient.from('orders').select('*').order('id', ascending: true).asStream();

      await for (final orders in response) {
        orders.forEach((order) => allOrders.add(OrderModel.fromSnapshot(order)));
      }      
      return EasyRHelperFunctions.generateUsers(36);
      
      /////////-remove-and-uncomment all below-//////////

      // List<UserModel> allUsers = [];
      // final response = supabaseClient.from('users').select('*').order('id', ascending: true).asStream();

      // await for (final users in response) {
      //   users.forEach((user) => allUsers.add(UserModel.fromSnapshot(user)));
      // }

      // return allUsers;      
    } catch (e) {
      EasyRLoggerHelper.error('Repo getting users failed: $e.toString()');
      throw Exception('Error fetching users: $e');
    }
  }

  Future<List<OrderModel>> fetchUserOrders(String userId) async {
    try {
      ////////////////////////////////////////
      List<OrderModel> allOrders = [];
      final response = supabaseClient.from('orders').select('*').order('id', ascending: true).asStream();

      await for (final orders in response) {
        orders.forEach((order) => allOrders.add(OrderModel.fromSnapshot(order)));
      }        
      return EasyRHelperFunctions.generateOrders(5);
      /////////-remove-and-uncomment all below-//////////

      // List<OrderModel> allOrders = [];
      // final response = supabaseClient.from('orders').select('*').eq('id', userId).order('id', ascending: true).asStream();

      // await for (final users in response) {
      //   users.forEach((user) => allOrders.add(OrderModel.fromSnapshot(user)));
      // }

      // return allOrders;      
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  Future<UserModel> fetchUserDetails(String userId) async {
    try {
      List<UserModel> allUsers = [];
      final response = supabaseClient.from('users').select('*').eq('id', userId).order('id', ascending: true).asStream();

      await for (final users in response) {
        users.forEach((user) => allUsers.add(UserModel.fromSnapshot(user)));
      }

      if(allUsers.isNotEmpty){
        return allUsers.first;
      } else {
        throw 'No user found with this id, $userId';
      }      
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }  

  Future<void> deleteUser(String? userId) async {
    try {
      await supabaseClient.from('users').delete().eq('id', userId ?? '');    
    } catch (e) {
      throw Exception('Error deleting users: $e');
    }
  }

  Future<String> createUser(UserModel user) async {
    try {
      final insertedRow = await supabaseClient.from('users').insert(user.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      //print(error.toString());
      throw error.toString();
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await supabaseClient.from('users').update(user.toMapWithId()).eq('id', user.id ?? '');
    } catch(error) {
      throw error.toString();
    }
  }
}