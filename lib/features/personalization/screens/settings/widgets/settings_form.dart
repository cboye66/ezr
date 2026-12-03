import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/currencies.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SettingsForm extends StatelessWidget {
  const SettingsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SettingsController());
    //final controller =  SettingsController.instance;
    // final controller = sl<SettingsController>();
    
    controller.businessNameController.text = controller.settings.value.businessName;
    controller.deliveryLocationsController.text = controller.settings.value.deliveryLocations;
    controller.taxController.text = controller.settings.value.taxRate.toString();
    controller.shippingController.text = controller.settings.value.shippingCost.toString();
    controller.freeShippingThresholdController.text = controller.settings.value.freeShippingThreshold.toString();
    return Column(
      children: [
        EasyRoundedContainer(
          padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.md, vertical: EasyRSizes.lg),
          child: Column(
            children: [
              // FutureBuilder(
              //   future: controller.fetchSettingDetails(),
              //   builder: (context, asyncSnapshot) {
              //     return 
                  Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppLocalizations.of(context)!.nSettings('all'), style: Theme.of(context).textTheme.headlineSmall),
                        const SizedBox(height: EasyRSizes.spaceBtwItems),
                        TextFormField(
                          controller: controller.businessNameController,
                          decoration: InputDecoration(
                            hintText: AppLocalizations.of(context)!.bizname,
                            label: Text(AppLocalizations.of(context)!.bizname),
                            prefixIcon: const Icon(Iconsax.tag),
                          ),
                          validator: (value) => EasyRValidator.validateEmptyText('App Name', value),
                        ),
                        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                        !EasyRDeviceUtils.isMobileScreen(context) ? Row (
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: controller.deliveryLocationsController,
                                decoration: const InputDecoration(
                                  hintText: "Comma separated delivery Locations",
                                  label: Text( 'Delivery Locations'),
                                  //enabled: false,
                                  prefixIcon: Icon(Iconsax.car),
                                ),
                                validator: (value) => EasyRValidator.validateEmptyText('Delivery Locations', value),
                              ),
                            ),
                            const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                            // Expanded(
                            //   child: TextFormField(
                            //     controller: controller.taxController,
                            //     decoration: InputDecoration(
                            //       hintText: AppLocalizations.of(context)!.nSettings("tax"),
                            //       label: Text( '${AppLocalizations.of(context)!.nSettings("tax")} (%)'),
                            //       //enabled: false,
                            //       prefixIcon: const Icon(Iconsax.percentage_circle),
                            //     ),
                            //     validator: (value) => EasyRValidator.validateEmptyText('Tax Rate', value),
                            //   ),
                            // ),
                            // const SizedBox(width: EasyRSizes.spaceBtwInputFields),                  
                            // Expanded(
                            //   child: TextFormField(
                            //     controller: controller.shippingController,
                            //     decoration: InputDecoration(
                            //       hintText: AppLocalizations.of(context)!.nSettings("shipping"),
                            //       label: Text(AppLocalizations.of(context)!.nSettings("shipping")),
                            //       prefixIcon: const Icon(Iconsax.ship),
                            //       //enabled: false,
                            //     ),
                            //     validator: (value) => EasyRValidator.validateEmptyText('Shipping Cost', value),
                            //   ),
                            // ),
                            // const SizedBox(width: EasyRSizes.spaceBtwInputFields),
                            
                            // Expanded(
                            //   child: TextFormField(
                            //     controller: controller.freeShippingThresholdController,
                            //     decoration: InputDecoration(
                            //       hintText: AppLocalizations.of(context)!.nSettings("free"),
                            //       label: Text(AppLocalizations.of(context)!.nSettings("free")),
                            //       prefixIcon: const Icon(Iconsax.maximize),
                            //       //enabled: false
                            //     ),
                            //     validator: (value) => EasyRValidator.validateEmptyText('Free Shipping Threshold', value),
                            //   ),
                            // ),
                          ],
                        ) : const SizedBox.shrink(),
                        EasyRDeviceUtils.isMobileScreen(context) ?
                          TextFormField(
                            controller: controller.deliveryLocationsController,
                            decoration: const InputDecoration(
                              hintText: "Comma separated delivery Locations",
                              label: Text( 'Delivery Locations'),
                              //enabled: false,
                              prefixIcon: Icon(Iconsax.truck),
                            ),
                            validator: (value) => EasyRValidator.validateEmptyText('Delivery Locations', value),
                          ) : const SizedBox.shrink(),
                        // EasyRDeviceUtils.isMobileScreen(context) ?
                        //   TextFormField(
                        //     controller: controller.taxController,
                        //     decoration: InputDecoration(
                        //       hintText: AppLocalizations.of(context)!.nSettings("tax"),
                        //       label: Text( '${AppLocalizations.of(context)!.nSettings("tax")} (%)'),
                        //       //enabled: false,
                        //       prefixIcon: const Icon(Iconsax.percentage_circle),
                        //     ),
                        //     validator: (value) => EasyRValidator.validateEmptyText('Tax Rate', value),
                        //   ) : const SizedBox.shrink(),
                        // const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                        // EasyRDeviceUtils.isMobileScreen(context) ?
                        //   TextFormField(
                        //     controller: controller.shippingController,
                        //     decoration: InputDecoration(
                        //       hintText: AppLocalizations.of(context)!.nSettings("shipping"),
                        //       label: Text(AppLocalizations.of(context)!.nSettings("shipping")),
                        //       prefixIcon: const Icon(Iconsax.ship),
                        //       //enabled: false,
                        //     ),
                        //     validator: (value) => EasyRValidator.validateEmptyText('Shipping Cost', value),
                        //   ) : const SizedBox.shrink(),
                        // const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                        // EasyRDeviceUtils.isMobileScreen(context) ?
                        //   TextFormField(
                        //     controller: controller.freeShippingThresholdController,
                        //     decoration: InputDecoration(
                        //       hintText: AppLocalizations.of(context)!.nSettings("free"),
                        //       label: Text(AppLocalizations.of(context)!.nSettings("free")),
                        //       prefixIcon: const Icon(Iconsax.maximize),
                        //       //enabled: false
                        //     ),
                        //     validator: (value) => EasyRValidator.validateEmptyText('Phone Number', value),
                        //   ) : const SizedBox.shrink(),                      
                        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                        Obx(() => DropdownButtonFormField<String>(
                          initialValue: controller.selectedCurrency.value,
                          decoration: const InputDecoration(
                            label: Text('Currency'),
                            prefixIcon: Icon(Iconsax.dollar_circle),
                          ),
                          items: EasyRCurrencies.supported
                              .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                              .toList(),
                          onChanged: (value) {
                            if (value != null) controller.selectedCurrency.value = value;
                          },
                        )),
                        const SizedBox(height: EasyRSizes.spaceBtwInputFields),
                        SizedBox(
                          width: double.infinity,
                          child: Obx(
                            () => ElevatedButton(
                              onPressed: () {
                                controller.loading.value ? () {} : controller.updateSettingInformation();
                              },
                              child: controller.loading.value ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2) : Text(AppLocalizations.of(context)!.save),
                            ),
                          ),
                        ),                       
                      ],
                    ),
                  )
              //   }
              // ),
            ],
          ),
        ),
      ],
    );
  }
}