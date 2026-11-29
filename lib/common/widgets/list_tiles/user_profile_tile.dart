import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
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
    final profileController = ProfilesController.instance;
    final settingsController = SettingsController.instance;
    return Obx(
      () => ListTile(
        leading: EasyRCircularImage(
          imageType: profileController.profiles.value.profileImage != null ? ImageType.network : ImageType.asset,
          image: profileController.profiles.value.profileImage ?? EasyRImages.blueAppLogo,
          width: profileController.loading.value ? 50 : 55,
          padding: 0,
        ),
        title: Text(profileController.profiles.value.username ?? '', style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
        subtitle: Text(profileController.profileEmail.value, style: Theme.of(context).textTheme.bodyMedium!.apply(color: EasyRColors.white)),
        trailing: IconButton(
          onPressed: settingsController.settings.value.userId.isNotEmpty ? onPressed : null,
          icon: const Icon(Iconsax.edit, color: EasyRColors.white),
        ),
      ),
    );
  }
}