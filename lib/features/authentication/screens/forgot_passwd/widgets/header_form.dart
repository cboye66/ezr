import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';

class HeaderAndForm extends StatefulWidget {
  const HeaderAndForm({
    super.key,
  });

  @override
  State<HeaderAndForm> createState() => _HeaderAndFormState();
}

class _HeaderAndFormState extends State<HeaderAndForm> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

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
          key: formKey,
          child: TextFormField(
            controller: emailController,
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
          child: ElevatedButton(onPressed: () => Get.toNamed(BaseRoutes.resetPasswd, parameters: {'email': emailController.text.trim()}), child: const Text(EasyRTexts.submit)),
        ),
        const SizedBox(height: EasyRSizes.spaceBtwSections * 2)
      ]
    );
  }
}