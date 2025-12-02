import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';

class EasyRLoginForm extends StatelessWidget {
  const EasyRLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: EasyRSizes.spaceBtwSections),
        child: Column(
          children: [
            //const SizedBox(height: EasyRSizes.spaceBtwSections),
            TextFormField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct),
                labelText: EasyRTexts.email,
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields),
            TextFormField(
              obscureText: true,
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.security),
                labelText: EasyRTexts.password,
                suffixIcon: Icon(Iconsax.eye_slash),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwInputFields / 2),
            Row (
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row (
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(value: false, onChanged: (value) {}),
                    const Text(EasyRTexts.rememberMe),
                  ],
                ),
                TextButton(
                  onPressed: () => Get.toNamed(BaseRoutes.forgotPasswd),
                  child: const Text(EasyRTexts.forgetPassword),
                ),
              ],
            ),
            const SizedBox(height: EasyRSizes.spaceBtwSections),
            SizedBox(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text(EasyRTexts.signIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}