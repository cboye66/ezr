import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/common/theme/color_palette.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';


class HeaderOne extends StatelessWidget implements PreferredSizeWidget {
  const HeaderOne({super.key, this.scaffoldKey});

  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfilesController());
    return Container(
      decoration: const BoxDecoration(
        //gradient: LinearGradient(colors: [EasyRColors.primary, EasyRColors.accent, EasyRColors.hoverPrimary]),
        color: ColorPalette.whiteColor,
        border: Border(bottom: BorderSide(color: EasyRColors.grey, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: EasyRSizes.md, vertical: EasyRSizes.sm),
      child: AppBar(
        automaticallyImplyLeading: EasyRDeviceUtils.isDesktopScreen(context) ? false : true,
        leading: !EasyRDeviceUtils.isDesktopScreen(context) ? IconButton( onPressed: () => scaffoldKey?.currentState?.openDrawer(), icon: const Icon(Iconsax.menu)) : null,
        title: EasyRDeviceUtils.isDesktopScreen(context) ? SizedBox( width: 400,
              child: TextFormField ( decoration: const InputDecoration( prefixIcon:  Icon(Iconsax.search_normal), hintText: 'Search anything ...'))) : null,
        actions: [
          if (!EasyRDeviceUtils.isDesktopScreen(context)) IconButton( onPressed: (){}, icon: const Icon(Iconsax.search_normal)),
          IconButton(onPressed:  () {}, icon: const Icon(Iconsax.notification)),
          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Obx(
                () => EasyRoundedImage(
                  imageType: controller.profiles.value.profileImage != null ? ImageType.network : ImageType.asset, 
                  image: controller.profiles.value.profileImage ?? EasyRImages.user, 
                  applyImageRadius: !controller.loading.value,
                ),
              ),
              const SizedBox(width: EasyRSizes.sm),
              
              if(!EasyRDeviceUtils.isMobileScreen(context))
                Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(controller.profiles.value.username ?? '', style: Theme.of(context).textTheme.titleLarge),
                      Text(controller.profiles.value.statusMessage ?? '', style: Theme.of(context).textTheme.labelMedium)
                    ],
                  ),
                )
                
            ],
          )
        ]
      )

    );
  }
  
  @override

  Size get preferredSize => Size.fromHeight(EasyRDeviceUtils.getAppBarHeight() + 15);
}