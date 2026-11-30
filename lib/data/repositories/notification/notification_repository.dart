import 'package:easyriz/features/shop/models/notifications/notification_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationRepository extends GetxController {
  static NotificationRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  Future<void> saveDeviceToken(String userId, String token, String platform) async {
    try {
      await supabaseClient.from('device_tokens').upsert({
        'user_id': userId,
        'token': token,
        'platform': platform,
      }, onConflict: 'user_id,token');
    } catch (e) {
      EasyRLoggerHelper.error('saveDeviceToken: $e');
    }
  }

  Future<void> removeDeviceToken(String userId, String token) async {
    try {
      await supabaseClient
          .from('device_tokens')
          .delete()
          .eq('user_id', userId)
          .eq('token', token);
    } catch (e) {
      EasyRLoggerHelper.error('removeDeviceToken: $e');
    }
  }

  Future<List<NotificationModel>> fetchNotifications(String userId) async {
    try {
      final rows = await supabaseClient
          .from('notifications')
          .select('*')
          .eq('user_id', userId)
          .order('created_at', ascending: false)
          .limit(50);
      return rows.map((r) => NotificationModel.fromSnapshot(r)).toList();
    } catch (e) {
      EasyRLoggerHelper.error('fetchNotifications: $e');
      return [];
    }
  }

  Future<void> markAllRead(String userId) async {
    try {
      await supabaseClient
          .from('notifications')
          .update({'read': true})
          .eq('user_id', userId)
          .eq('read', false);
    } catch (e) {
      EasyRLoggerHelper.error('markAllRead: $e');
    }
  }

  Future<void> clearAll(String userId) async {
    try {
      await supabaseClient
          .from('notifications')
          .delete()
          .eq('user_id', userId);
    } catch (e) {
      EasyRLoggerHelper.error('clearAll notifications: $e');
    }
  }
}
