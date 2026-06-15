import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRUserProfileTile extends StatelessWidget {
  const EasyRUserProfileTile({
    super.key, required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfilesController());
    return Obx(
      () => ListTile(
        leading: EasyRCircularImage(
          imageType: controller.profiles.value.profileImage != null ? ImageType.network : ImageType.asset, 
          image: controller.profiles.value.profileImage ?? EasyRImages.blueAppLogo, 
          width: controller.loading.value ? 50 : 55,
          //height: 60,
          padding: 0,
        ),
        title: Text(controller.profiles.value.username ?? '', style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
        subtitle: Text(controller.profileEmail.value, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
        trailing: controller.profiles.value.username != null ? IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: EasyRColors.white)) : null,
      ),
    );
  }
}