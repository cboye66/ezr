import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SettingsRepository extends GetxController {
  static SettingsRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();

  // Future<void> registerSettings(SettingsModel setting ) async {
  //   try {
  //     await supabaseClient.from('settings').insert(setting.toMap());
  //   } catch (e) {
  //     throw Exception('Error occurred while registering settings. {$e.toString()}');
  //   }
  // }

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
      await supabaseClient.from('settings').update(data).eq('userId', user!.id);
    } catch(error) {
      EasyRLoggerHelper.error('Repo updating settings specific value failed: $error.toString()');
      throw error.toString();
    }    
  }

}