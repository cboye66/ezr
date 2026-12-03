import 'package:easyriz/features/shop/models/orders/order_model.dart';
import 'package:easyriz/features/shop/models/users/user_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserRepository extends GetxController{
  // Repository methods here
  static UserRepository get instance => Get.find();

  SupabaseClient get supabaseClient => sl();

  Future<List<UserModel>> getAllUsers() async {
    try {
      // Fetch all profiles (username, profileImage, userId, createdAt)
      final profileRows = await supabaseClient
          .from('profiles')
          .select('userId, username, profileImage, createdAt')
          .order('createdAt', ascending: true);

      if (profileRows.isEmpty) return [];

      final userIds = profileRows.map((r) => r['userId'] as String).toList();

      // Batch-fetch settings for role lookup
      final settingsRows = await supabaseClient
          .from('settings')
          .select('userId, userRole')
          .filter('userId', 'in', userIds);

      final roleByUserId = <String, String>{
        for (final s in settingsRows)
          (s['userId'] as String): (s['userRole'] as String? ?? ''),
      };

      return profileRows.map((row) {
        final userId = row['userId'] as String;
        return UserModel(
          id: userId,
          email: '',
          username: row['username'] as String? ?? '',
          profilePicture: row['profileImage'] as String?,
          phoneNumber: '',
          userRole: UserRole.fromString(roleByUserId[userId]),
          createdAt: row['createdAt'] != null
              ? DateTime.tryParse(row['createdAt'] as String)
              : null,
        );
      }).toList();
    } catch (e) {
      EasyRLoggerHelper.error('Repo getting users failed: $e.toString()');
      throw Exception('Error fetching users: $e');
    }
  }

  Future<List<OrderModel>> fetchUserOrders(String userId) async {
    try {
      List<OrderModel> allOrders = [];
      final response = supabaseClient.from('orders').select('*').eq('userId', userId).order('id', ascending: true).asStream();

      await for (final orders in response) {
        for (final order in orders) { allOrders.add(OrderModel.fromSnapshot(order)); }
      }
      return allOrders;
    } catch (e) {
      throw Exception('Error fetching user orders: $e');
    }
  }

  Future<UserModel> fetchUserDetails(String userId) async {
    try {
      List<UserModel> allUsers = [];
      final response = supabaseClient.from('profiles').select('*').eq('userId', userId).order('id', ascending: true).asStream();

      await for (final users in response) {
        for (final user in users) { allUsers.add(UserModel.fromSnapshot(user)); }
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
      await supabaseClient.from('profiles').delete().eq('userId', userId ?? '');
    } catch (e) {
      throw Exception('Error deleting users: $e');
    }
  }

  Future<void> updateUserRole(String userId, UserRole role) async {
    try {
      final callerRole = UserRole.fromString(
        (await supabaseClient.from('settings').select('userRole').eq('userId', supabaseClient.auth.currentUser?.id ?? '').maybeSingle())?['userRole'] as String? ?? '',
      );
      if (!callerRole.canAccessDashboard) throw Exception('Forbidden');
      await supabaseClient
          .from('settings')
          .update({'userRole': role.name})
          .eq('userId', userId);
    } catch (e) {
      throw Exception('Error updating user role: $e');
    }
  }

  Future<String> createUser(UserModel user) async {
    try {
      final insertedRow = await supabaseClient.from('profiles').insert(user.toMap()).select('id');

      //get insert id and return
      return (insertedRow.first['id']).toString();
    } catch(error) {
      throw error.toString();
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await supabaseClient.from('profiles').update(user.toMapWithId()).eq('userId', user.id ?? '');
    } catch(error) {
      throw error.toString();
    }
  }
}