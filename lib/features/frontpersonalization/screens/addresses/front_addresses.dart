import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/add_new_address.dart';
import 'package:easyriz/features/frontpersonalization/screens/addresses/widgets/single_address.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FrontUserAddressesScreen extends StatelessWidget {
  const FrontUserAddressesScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
      body: const SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRSingleAddress(selectedAddress: true,),
              EasyRSingleAddress(selectedAddress: false),
              EasyRSingleAddress(selectedAddress: false),
            ],
          ), 
        ),
      ),
    );
  }
}

