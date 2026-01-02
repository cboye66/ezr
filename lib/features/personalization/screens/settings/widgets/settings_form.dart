import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SettingsForm extends StatelessWidget {
  const SettingsForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        EasyRoundedContainer(
          padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.md, vertical: EasyRSizes.lg),
          child: Column(
            children: [
              Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('App Settings', style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    TextFormField(
                      decoration: const InputDecoration(
                        hintText: 'App Name',
                        label: Text('App Name'),
                        prefixIcon: Icon(Iconsax.user),
                      ),
                      validator: (value) => EasyRValidator.validateEmptyText('App Name', value),
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                    !EasyRDeviceUtils.isMobileScreen(context) ? Row (
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Tax Rate',
                              label: Text('Tax Rate (%)'),
                              //enabled: false,
                              prefixIcon: Icon(Iconsax.user),
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Tax Rate', value),
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.spaceBtwInputFields),
              
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Shipping Cost',
                              label: Text('Shipping Cost'),
                              prefixIcon: Icon(Iconsax.forward),
                              enabled: false,
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Shipping Cost', value),
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                        
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Phone Number',
                              label: Text('Phone Number'),
                              prefixIcon: Icon(Iconsax.call),
                              //enabled: false
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Phone Number', value),
                          ),
                        ),
                      ],
                    ) : SizedBox.shrink(),
                    EasyRDeviceUtils.isMobileScreen(context) ?
                      TextFormField(
                        decoration: const InputDecoration(
                          hintText: 'Tax Rate',
                          label: Text('Tax Rate (%)'),
                          //enabled: false,
                          prefixIcon: Icon(Iconsax.user),
                        ),
                        validator: (value) => EasyRValidator.validateEmptyText('Tax Rate', value),
                      ) : const SizedBox.shrink(),
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                    EasyRDeviceUtils.isMobileScreen(context) ?
                      TextFormField(
                        decoration: const InputDecoration(
                          hintText: 'Shipping Cost',
                          label: Text('Shipping Cost'),
                          prefixIcon: Icon(Iconsax.forward),
                          enabled: false,
                        ),
                        validator: (value) => EasyRValidator.validateEmptyText('Shipping Cost', value),
                      ) : const SizedBox.shrink(),
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                    EasyRDeviceUtils.isMobileScreen(context) ?
                      TextFormField(
                        decoration: const InputDecoration(
                          hintText: 'Phone Number',
                          label: Text('Phone Number'),
                          prefixIcon: Icon(Iconsax.call),
                          //enabled: false
                        ),
                        validator: (value) => EasyRValidator.validateEmptyText('Phone Number', value),
                      ) : const SizedBox.shrink(),                      
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Handle form submission
                        },
                        child: const Text('Update Settings'),
                      ),
                    ),                       
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}