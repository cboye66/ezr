import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Add your profile form fields here
        EasyRoundedContainer(
          padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.md, vertical: EasyRSizes.lg  ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Profile Form', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              Form(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'First Name',
                              label: Text('First Name'),
                              prefixIcon: Icon(Iconsax.user),
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('First Name', value),
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Last Name',
                              label: Text('Last Name'),
                              //enabled: false,
                              prefixIcon: Icon(Iconsax.user),
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Last Name', value),
                          ),
                        ),
                        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                      ]
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: const InputDecoration(
                              hintText: 'Email',
                              label: Text('Email'),
                              prefixIcon: Icon(Iconsax.forward),
                              enabled: false,
                            ),
                            validator: (value) => EasyRValidator.validateEmail(value),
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
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        
                        onPressed: () {
                          // Handle form submission
                        },
                        child: const Text('Update Profile'),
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