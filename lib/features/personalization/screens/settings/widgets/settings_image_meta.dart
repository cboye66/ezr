import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsImageAndMeta extends StatelessWidget {
  const SettingsImageAndMeta({super.key});  

  @override
  Widget build(BuildContext context) {
    //final controller = sl<SettingsController>();
    final controller = Get.put(SettingsController());
    //final controller = SettingsController.instance;
    //controller.businessNameController.text = controller.settings.value.businessLogo!;
    //print('url2-${controller.settings.value.businessLogo} - ${controller.businessNameController.text}');
    return EasyRoundedContainer(
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.lg, horizontal: EasyRSizes.md),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              // Profile Image
              Obx(
                () => EasyRImageUploader(
                  imageType: controller.settings.value.businessLogo != null ? ImageType.network : ImageType.asset, 
                  image: controller.settings.value.businessLogo ?? EasyRImages.user, 
                  circular: true,
                  onIconButtonPressed: () => controller.updateBusinessLogo(),
                  loading: controller.loading.value,
                  right: 10, 
                  bottom: 20, 
                  left: null, 
                  height: 200, 
                  width: 200
                )
              ),
              // const EasyRImageUploader(
              //   imageType: ImageType.asset, 
              //   image: EasyRImages.user, 
              //   circular: true, 
              //   right: 10, 
              //   bottom: 20, 
              //   left: null, 
              //   height: 180, 
              //   width: 180
              // ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() => Text(controller.settings.value.businessName, style: Theme.of(context).textTheme.titleLarge)),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              // Text('support@easyriz.com', style: Theme.of(context).textTheme.bodyMedium),
              // const SizedBox(height: EasyRSizes.spaceBtwSections),
            ],
          ),
        ],
      ),
    );
  }
}