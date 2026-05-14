import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/add_new_address.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/widgets/single_address.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FrontUserAddressesScreen extends StatelessWidget {
  const FrontUserAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance; //Get.put(AddressController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: EasyRColors.primary,
        onPressed: () => Get.to(() => const AddNewAddressScreen()),
        child: const Icon(Iconsax.add, color: EasyRColors.white, size: EasyRSizes.iconLg,),
      ),
      appBar: EasyRAppBar(
        showBackArrow: true,
        title: Text('Addresses', style: Theme.of(context).textTheme.headlineMedium),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Obx(
            () => FutureBuilder(
              key: Key(controller.refreshData.value.toString()),
              future: controller.getAllUserAddresses(), 
              builder: (context, snapshot) {
            
                final response = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot);
                if (response != null) return response;
            
                final addresses = snapshot.data!;
                //addresses.sort((a, b) => a.selectedAddress.toString().compareTo(b.selectedAddress.toString()),);
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: addresses.length,
                  itemBuilder: (_, index) => EasyRSingleAddress(address: addresses[index], onTap: () async { await controller.selectAddress(addresses[index]);}, showDeleteButton: true),
                );
              }
            ),
          )
        ),
      ),
    );
  }
}

