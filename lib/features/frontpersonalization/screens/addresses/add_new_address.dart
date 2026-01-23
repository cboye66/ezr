import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddNewAddressScreen extends StatelessWidget {
  const AddNewAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EasyRAppBar(showBackArrow: true, title: Text('Add New Address'),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Form(
            child: Column(
              children: [
                TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.user), labelText: 'Name')),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.call), labelText: 'Phone Number')),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),

                Row(
                  children: [
                    Expanded(child: TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.building), labelText: 'Street'))),
                    const SizedBox(width: EasyRSizes.spaceBtwInputFields,),
                    Expanded(child: TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.card_pos), labelText: 'Postal Code'))),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                Row(
                  children: [
                    Expanded(child: TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.map), labelText: 'City'))),
                    const SizedBox(width: EasyRSizes.spaceBtwInputFields,),
                    Expanded(child: TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.safe_home), labelText: 'State/Region'))),
                  ],
                ),
                const SizedBox(height: EasyRSizes.spaceBtwInputFields,),
                TextFormField(decoration: const InputDecoration(prefixIcon: Icon(Iconsax.global), labelText: 'Country')),

                const SizedBox(height: EasyRSizes.defaultSpace * 2,),
                SizedBox(width: double.infinity, child:  ElevatedButton(onPressed: () {}, child: Text('Save')),)
              ],
            ) 
          ), 
        ),
      ),
    );
  }
}