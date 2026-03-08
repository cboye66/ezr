import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddressRepository extends GetxController {
  static AddressRepository get instance => Get.find();
  
  final SupabaseClient supabaseClient = sl();

  Future<List<AddressModel>> fetchUserAddresses() async {
    try {
      //return EasyRHelperFunctions.generateAddresses(2);
      final User? user = supabaseClient.auth.currentUser; 
      List<AddressModel> allAddresses = [];
      final response = supabaseClient.from('addresses').select('*').eq('userId', user!.id).order('id', ascending: true).asStream();

      await for (final addresses in response) {
        addresses.forEach((address) => allAddresses.add(AddressModel.fromSnapshot(address)));
      }

      return allAddresses;            
    } catch (e) {
      throw 'Repository Error: Fetching User addresses failed ${e.toString()}';
    }
  }


  Future<List<AddressModel>> fetchCustomerAddresses(String id) async {
    try {
      List<AddressModel> allAddresses = [];
      final response = supabaseClient.from('addresses').select('*').eq('userId', id).order('id', ascending: true).asStream();

      await for (final addresses in response) {
        addresses.forEach((address) => allAddresses.add(AddressModel.fromSnapshot(address)));
      }
      return allAddresses;            
    } catch (e) {
      throw 'Repository Error: Fetching User addresses failed ${e.toString()}';
    }
  }  

  Future<void> updateSelectedField(String addressId, bool selected ) async {
    try {
    final User? user = supabaseClient.auth.currentUser;
    supabaseClient.from('addresses').update({'selectedAddress': selected}).eq('userId', user!.id).eq('id', addressId);

    } catch (e) {
      throw 'Repository Error: Updating selected address failed ${e.toString()}';
    }    
  }

  Future<String> addAddress(AddressModel address) async {
    try {
      final insertedRow = await supabaseClient.from('addresses').insert(address.toMap()).select('id');
      return (insertedRow.first['id']).toString();
    } catch (e) {
      throw 'Repository error: Adding address failed ${e.toString()}';
    }
  }

  Future<void> deleteAddress(String? addressId) async {
    try {
      await supabaseClient.from('addresses').delete().eq('id', addressId ?? '');    
    } catch (e) {
      throw Exception('Error deleting users: $e');
    }
  }

  Future<void> updateUser(AddressModel address) async {
    try {
      await supabaseClient.from('users').update(address.toMapWithId()).eq('id', address.id ?? '');
    } catch(error) {
      throw error.toString();
    }
  }



}