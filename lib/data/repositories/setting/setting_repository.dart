import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsRepository extends GetxController {
  static SettingsRepository get instance => Get.find();

  SupabaseClient get supabaseClient => sl();

  // Future<void> registerSettings(SettingsModel setting ) async {
  //   try {
  //     await supabaseClient.from('settings').insert(setting.toMap());
  //   } catch (e) {
  //     throw Exception('Error occurred while registering settings. {$e.toString()}');
  //   }
  // }

  Future<List<SettingsModel>> getAllFrontShops() async {
    try {
      List<SettingsModel> allShops = [];
      final response = supabaseClient.from('settings').select('*').neq('businessName', Null).eq('userRole', 'editor').eq('isActive', true).order('id', ascending: true).asStream();

      await for (final settings in response) {
        for (final setting in settings) { allShops.add(SettingsModel.fromSnapshot(setting)); }
      }

      return allShops;      
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      throw Exception('Error fetching settings: $e');
    }
  }  

  Future<SettingsModel> getSettings() async {
    try {
      final User? user = supabaseClient.auth.currentUser;
      if(user == null) {
        return SettingsModel(userId: '');
      }
      final response = await supabaseClient.from('settings').select('*').eq('userId', user.id).asStream().first;
      
      //final l = (await response.first).length;
      if(response.isNotEmpty) {
        return SettingsModel.fromSnapshot(response.first);
      }  else {
        return SettingsModel(userId: '');
      }
    } catch (e) {
      EasyRLoggerHelper.error('Repo get settings failed: $e.toString()');
      throw Exception('Error occurred while getting settings. {$e.toString()}');
    }
  }

  Future<SettingsModel> getSettingsByUserId(String userId) async {
    try {
      final response = await supabaseClient.from('settings').select('*').eq('userId', userId).asStream().first;
      
      //final l = (await response.first).length;
      if(response.isNotEmpty) {
        return SettingsModel.fromSnapshot(response.first);
      }  else {
        return SettingsModel(userId: '');
      }
    } catch (e) {
      EasyRLoggerHelper.error('Repo get settings by user ID failed: $e.toString()');
      throw Exception('Error occurred while getting settings by user ID. {$e.toString()}');
    }
  }


  Future<void> updateSetting(SettingsModel setting) async {
    try {
      await supabaseClient.from('settings').update(setting.toMapWithId()).eq('userId', setting.userId);
    } catch(error) {
      EasyRLoggerHelper.error('Repo updating settings failed: $error.toString()');
      throw Exception(error.toString());
    }
  }

  Future<void> updateSettingSpecificValue(Map<String, dynamic> data) async {
    try {
      final User? user = supabaseClient.auth.currentUser;
      // Strip fields that must only be changed server-side or by admin
      final sanitised = Map<String, dynamic>.from(data)
        ..remove('userRole')
        ..remove('isActive');
      await supabaseClient.from('settings').update(sanitised).eq('userId', user!.id);
    } catch(error) {
      EasyRLoggerHelper.error('Repo updating settings specific value failed: $error.toString()');
      throw error.toString();
    }
  }

  /// Admin-only: toggle a shop's active state by userId.
  Future<void> setShopActive(String userId, bool isActive) async {
    try {
      final callerRole = UserRole.fromString(SettingsController.instance.settings.value.userRole);
      if (!callerRole.canAccessDashboard) throw Exception('Forbidden');
      await supabaseClient.from('settings').update({'isActive': isActive}).eq('userId', userId);
    } catch (error) {
      EasyRLoggerHelper.error('Repo setShopActive failed: $error');
      throw Exception(error.toString());
    }
  }

}