import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/features/frontpersonalization/controllers/address_controller.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key, this.popTwice = false});

  final bool popTwice;

  @override
  Widget build(BuildContext context) {
    final controller = AddressController.instance;
    return Scaffold(
      appBar: const EasyRAppBar(showBackArrow: true, title: Text('Add New Address'),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Form(
            key: controller.addressFormKey,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.name,
                  validator: (value) => EasyRValidator.validateEmptyText('Name', value),
                  decoration: const InputDecoration(prefixIcon: Icon(Iconsax.user), labelText: 'Name')
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                TextFormField(
                  controller: controller.phoneNumber,
                  validator: (value) => EasyRValidator.validatePhoneNumber(value),
                  decoration: const InputDecoration(prefixIcon: Icon(Iconsax.call), labelText: 'Phone Number')),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),

                Row(
                  children: [
                    Expanded(child: TextFormField(
                      controller: controller.street,
                      validator: (value) => EasyRValidator.validateEmptyText('Street', value),
                      decoration: const InputDecoration(prefixIcon: Icon(Iconsax.building), labelText: 'Street'))),
                    const SizedBox(width: EasyRSizes.spaceBtwInputFields,),
                    Expanded(child: TextFormField(
                      controller: controller.postalCode,
                      validator: (value) => EasyRValidator.validateEmptyText('Postal Code', value),
                      decoration: const InputDecoration(prefixIcon: Icon(Iconsax.card_pos), labelText: 'Postal Code'))),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                Row(
                  children: [
                    Expanded(child: TextFormField(
                      controller: controller.city,
                      validator: (value) => EasyRValidator.validateEmptyText('City', value),
                      decoration: const InputDecoration(prefixIcon: Icon(Iconsax.map), labelText: 'City'))),
                    const SizedBox(width: EasyRSizes.spaceBtwInputFields,),
                    Expanded(child: TextFormField(
                      controller: controller.state,
                      decoration: const InputDecoration(prefixIcon: Icon(Iconsax.safe_home), labelText: 'State/Region/Province'))),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                TextFormField(
                  controller: controller.country,
                  validator: (value) => EasyRValidator.validateEmptyText('Country', value),
                  decoration: const InputDecoration(prefixIcon: Icon(Iconsax.global), labelText: 'Country')),

                const SizedBox(height: EasyRSizes.defaultSpace * 2,),
                SizedBox(width: double.infinity, child:  ElevatedButton(onPressed: () => controller.addNewAddresses(popTwice: popTwice), child: Text('Save')),)
              ],
            ) 
          ), 
        ),
      ),
    );
  }
}