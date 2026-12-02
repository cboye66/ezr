import 'package:easyriz/common/widgets/loaders/circular_loader.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/data/repositories/user/address_repository.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/add_new_address.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/widgets/single_address.dart';
import 'package:easyriz/features/shop/models/orders/address_model.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:easyriz/utils/helpers/network_manager.dart';
import 'package:easyriz/utils/logging/logger.dart';
import 'package:easyriz/utils/popups/full_screen_loader.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddressController extends GetxController {

  static AddressController get instance => sl<AddressController>();

  final name = TextEditingController();
  final phoneNumber = TextEditingController();
  final street = TextEditingController();
  final postalCode = TextEditingController();
  final state = TextEditingController();
  final city = TextEditingController();
  final country = TextEditingController();
  GlobalKey<FormState> addressFormKey = GlobalKey<FormState>();


  RxBool refreshData = true.obs;
  Rx<AddressModel> selectedAddress = AddressModel.empty().obs;

  final addressRepository = Get.put(AddressRepository());
  final SupabaseClient supabaseClient = sl();

  Future<List<AddressModel>> getAllUserAddresses() async {
    try {

      final addresses = await addressRepository.fetchUserAddresses();
      selectedAddress.value = addresses.firstWhere((e) => e.selectedAddress, orElse: () => AddressModel.empty());
      return addresses;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError);
      return [];
    }
  }

  Future<int> selectAddress(AddressModel address) async {
    try {

      Get.defaultDialog(
        title: '',
        onWillPop: () async {return false;},
        barrierDismissible: false,
        backgroundColor: Colors.transparent,
        content: const EasyRCircularLoader(),
      );

      if(selectedAddress.value.id != null) {
        addressRepository.updateSelectedField(selectedAddress.value.id!, false);
      }
      

      address.selectedAddress = true;
      selectedAddress.value = address;

      addressRepository.updateSelectedField(selectedAddress.value.id!, true);

      Get.back();
      return 0;
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.fetchDataError); 
      return 1;   
    }
  }

  Future<dynamic> selectNewAddressPopup(BuildContext context) {
    refreshData.toggle();
    return showModalBottomSheet(
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      context: context, 
      builder: (_) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(EasyRSizes.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRSectionHeading(title: 'Select Address'),
              FutureBuilder(
                future: getAllUserAddresses(), 
                builder: (_, snapshot) {
                  final response = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                  if(response != null) return response;
        
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (_, index) => EasyRSingleAddress(
                      address: snapshot.data![index], 
                      onTap: () async {
                        await selectAddress(snapshot.data![index]);
                        Get.back();
                      }
                    ),
                  );
                }
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () => Get.to(() => const AddNewAddressScreen(popTwice: true)), child: const Text('Add new Address'))
              )
            ],
          ),
        ),
      )
    );
  }

  Future<void> addNewAddresses({bool popTwice = false}) async {
    try {
      EasyRFullScreenLoader.popUpCircular();

      final isConnected = await sl<NetworkManager>().isConnected();
      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      if (!addressFormKey.currentState!.validate()) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      final currentUserId = supabaseClient.auth.currentUser?.id;
      if (currentUserId == null) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      final newRecord = AddressModel(
        userId: currentUserId,
        name: name.text.trim(),
        street: street.text.trim(),
        city: city.text.trim(),
        state: state.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        postalCode: postalCode.text.trim(),
        country: country.text.trim(),
        selectedAddress: true,
        createdAt: DateTime.now()
      );

      newRecord.id = await addressRepository.addAddress(newRecord);
      await selectAddress(newRecord);

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.createSuccess);
      
      refreshData.toggle();

      resetFormFields();
      selectedAddress.value = newRecord;

      Navigator.of(Get.context!).pop();
      if(popTwice) {
        Navigator.of(Get.context!).pop();
      }
    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.createItemError);
    }
  }

  Future<void> deleteAddress(String addressId) async {
    try {
      EasyRFullScreenLoader.popUpCircular();

      final isConnected = await sl<NetworkManager>().isConnected();
      if (!isConnected) {
        EasyRFullScreenLoader.stopLoading();
        return;
      }

      await addressRepository.deleteAddress(addressId);

      EasyRFullScreenLoader.stopLoading();

      EasyRLoaders.successSnackBar(title: AppLocalizations.of(Get.context!)!.success, message: AppLocalizations.of(Get.context!)!.deleteSuccess);
      final selectedAdd = selectedAddress.value;
      refreshData.toggle();
      selectedAddress.value = selectedAdd;
    
    } catch (e) {
      EasyRLoggerHelper.error(e.toString());
      EasyRFullScreenLoader.stopLoading();
      EasyRLoaders.errorSnackBar(title: AppLocalizations.of(Get.context!)!.error, message: AppLocalizations.of(Get.context!)!.createItemError);
    }
  }
  
  void resetFormFields() {
    name.clear();
    phoneNumber.clear();
    street.clear();
    state.clear();
    postalCode.clear();
    city.clear();
    country.clear();
    addressFormKey.currentState?.reset();
  }


}