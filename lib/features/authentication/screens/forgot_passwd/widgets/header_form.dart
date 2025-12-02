import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class HeaderAndForm extends StatelessWidget {
  const HeaderAndForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(onPressed: () => Get.back, icon: const Icon(Iconsax.arrow_left)),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Text(EasyRTexts.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Text(EasyRTexts.forgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 2),
    
        Form(
          child: TextFormField(
            decoration: const InputDecoration(
              labelText: EasyRTexts.email,
              prefixIcon: Icon(Iconsax.direct)
            ),
          ),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
        SizedBox(
          width: double.infinity,
          // child: ElevatedButton(onPressed: () => Get.toNamed(BaseRoutes.resetPasswd, arguments: 'some@get.mail'), child: const Text(EasyRTexts.submit)),
          child: ElevatedButton(onPressed: () => Get.toNamed(BaseRoutes.resetPasswd, parameters: {'email':'some@get.mail'}), child: const Text(EasyRTexts.submit)),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 2)
      ]
    );
  }
}