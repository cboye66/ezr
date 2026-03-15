import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final email = Get.parameters['email'] ?? '';

    return Column(
      // mainAxisSize: MainAxisSize.min,
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(onPressed: () => Get.offAllNamed(BaseRoutes.login), icon: const Icon(CupertinoIcons.clear)),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        const Image(image: AssetImage(EasyRImages.deliveredEmailIllustration), width: 300, height: 300),
    
        // TItle and Subtitle
        Text(EasyRTexts.changeYourPasswordTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Text(email, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Text(EasyRTexts.changeYourPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
    
        Row(
          children: [
            Expanded(child: SizedBox(child: ElevatedButton(onPressed: () => Get.offAllNamed(BaseRoutes.login), child: const Text(EasyRTexts.done),),)),
            const Expanded(child: SizedBox(width: EasyRSizes.spaceBtwItems)),
            Expanded(child: SizedBox(child: ElevatedButton(onPressed: () {}, child: const Text(EasyRTexts.resendEmail),),)),
          ],
        ),
    
      ]
    );
  }
}
