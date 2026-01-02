import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class SettingsImageAndMeta extends StatelessWidget {
  const SettingsImageAndMeta({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.lg, horizontal: EasyRSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              // Profile Image
              // Obx(
              //   () => const EasyRImageUploader(
              //     imageType: ImageType.asset, 
              //     image: EasyRImages.user, 
              //     circular: true, 
              //     right: 10, 
              //     bottom: 20, 
              //     left: null, 
              //     height: 200, 
              //     width: 200
              //   )
              // ),
              const EasyRImageUploader(imageType: ImageType.asset, image: EasyRImages.user, circular: true, right: 10, bottom: 20, left: null, height: 180, width: 180),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Text('John Doe Amin', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Text('support@easyriz.com', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
            ],
          ),
        ],
      ),
    );
  }
}