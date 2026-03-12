import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ProfileForm extends StatelessWidget {
  const ProfileForm({super.key});

  @override
  Widget build(BuildContext context) {

    //final controller = ProfilesController.instance;
    final controller = Get.put(ProfilesController());
    controller.usernameController.text = controller.profiles.value.username ?? '';
    controller.statusMessageController.text = controller.profiles.value.statusMessage ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Add your profile form fields here
        EasyRoundedContainer(
          padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.md, vertical: EasyRSizes.lg  ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppLocalizations.of(context)!.nProfiles('1'), style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: controller.usernameController,
                            decoration: InputDecoration(
                              hintText: AppLocalizations.of(context)!.nProfiles('uname'),
                              label: Text(AppLocalizations.of(context)!.nProfiles('uname')),
                              prefixIcon: const Icon(Iconsax.user),
                              enabled: false,
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Username', value),
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                        // Expanded(
                        //   child: TextFormField(
                        //     decoration: const InputDecoration(
                        //       hintText: 'Last Name',
                        //       label: Text('Last Name'),
                        //       //enabled: false,
                        //       prefixIcon: Icon(Iconsax.user),
                        //     ),
                        //     validator: (value) => EasyRValidator.validateEmptyText('Last Name', value),
                        //   ),
                        // ),
                        // const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                      ]
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: controller.statusMessageController,
                            decoration: InputDecoration(
                              border: const UnderlineInputBorder(),
                              focusedBorder: const UnderlineInputBorder(),
                              enabledBorder: const UnderlineInputBorder(),
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              hintText: AppLocalizations.of(context)!.nProfiles('status'),
                              label: Text(AppLocalizations.of(context)!.nProfiles('status')),
                              prefixIcon: const Icon(Iconsax.status),
                              //enabled: false,
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Status', value),
                          ),
                        ),
                        // const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                        
                        // Expanded(
                        //   child: TextFormField(
                        //     decoration: const InputDecoration(
                        //       hintText: 'Phone Number',
                        //       label: Text('Phone Number'),
                        //       prefixIcon: Icon(Iconsax.call),
                        //       //enabled: false
                        //     ),
                        //     validator: (value) => EasyRValidator.validateEmptyText('Phone Number', value),
                        //   ),
                        // ),
                      ],
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwSections),
                    SizedBox(
                      width: double.infinity,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: () {
                            controller.loading.value ? () {} : controller.updateProfileInformation();
                          },
                          child: controller.loading.value ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2) : Text(AppLocalizations.of(context)!.save),
                        ),
                      ),
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwSections),  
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