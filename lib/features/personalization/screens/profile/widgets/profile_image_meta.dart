import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/init_dependencies.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileImageAndMeta extends StatelessWidget {
  const ProfileImageAndMeta({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(ProfilesController());
    //final controller = ProfilesController.instance;
    final controller = sl<ProfilesController>();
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
                  imageType: controller.profiles.value.profileImage != null ? ImageType.network : ImageType.asset, 
                  image: controller.profiles.value.profileImage ?? EasyRImages.user, 
                  circular: true,
                  onIconButtonPressed: () => controller.updateProfileImage(),
                  loading: controller.loading.value,
                  right: 10, 
                  bottom: 20, 
                  left: null, 
                  height: 200, 
                  width: 200
                )
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() => Text(controller.profiles.value.username ?? '', style: Theme.of(context).textTheme.titleLarge)),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              Obx(() => Text(controller.profiles.value.statusMessage ?? '', style: Theme.of(context).textTheme.bodyMedium)),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
            ],
          ),
        ],
      ),
    );
  }
}