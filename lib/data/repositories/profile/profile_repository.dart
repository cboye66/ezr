import 'package:easyriz/features/personalization/models/profiles/profile_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilesRepository extends GetxController {
  static ProfilesRepository get instance => Get.find();

  final SupabaseClient supabaseClient = sl();
  

  // Future<void> registerProfiles(ProfilesModel profile ) async {
  //   try {
  //     await supabaseClient.from('profiles').insert(profile.toMap());
  //   } catch (e) {
  //     throw Exception('Error occurred while registering profiles. {$e.toString()}');
  //   }
  // }

  Future<ProfilesModel> getProfiles() async {
    try {

      final User? user = supabaseClient.auth.currentUser;
      if(user == null) {
        return ProfilesModel(userId: '');
      }      
      final response = await supabaseClient.from('profiles').select('*').eq('userId', user!.id).asStream().first;
      
      //final l = (await response.first).length;
      if(response.isNotEmpty) {
        return ProfilesModel.fromSnapshot(response.first);
      }  else {
        return ProfilesModel(userId: '');
      }
    } catch (e) {
      EasyRLoggerHelper.error('Repo get profiles failed $e.toString()');
      throw Exception(e.toString());
    }
  }

  Future<void> updateProfile(ProfilesModel profile) async {
    try {
      await supabaseClient.from('profiles').update(profile.toMapWithId()).eq('userId', profile.userId);
    } catch(error) {
      EasyRLoggerHelper.error('Repo updating profile $error.toString()');
      throw Exception(error.toString());
    }
  }

  Future<void> updateProfileSpecificValue(Map<String, dynamic> data) async {
    try {
      final User? user = supabaseClient.auth.currentUser;
      await supabaseClient.from('profiles').update(data).eq('userId', user!.id);
    } catch(error) {
      EasyRLoggerHelper.error('Repo updating profile specific value failed: $error.toString()');
      throw Exception(error.toString());
    }    
  }

}