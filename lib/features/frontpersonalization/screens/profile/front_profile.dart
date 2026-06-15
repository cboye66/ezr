import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/widgets/profile_menu.dart';
import 'package:easyriz/features/personalization/controllers/profiles/profile_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/popups/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:universal_html/js.dart';

class FrontProfileScreen extends StatelessWidget {
  const FrontProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfilesController());
    return Scaffold(
      appBar: const EasyRAppBar(showBackArrow: true, title: Text('Profile'),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    EasyRCircularImage(
                      imageType: controller.profiles.value.profileImage != null ? ImageType.network : ImageType.asset, 
                      image: controller.profiles.value.profileImage ?? EasyRImages.blueAppLogo, 
                      width: 80, 
                      height: 80,
                    ),
                    //TextButton(onPressed: () {}, child: const Text('Update Profile Pic')),
                    
                  ],
                ),
              ),
      
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const Divider(),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
              const EasyRAreaSectionHeading(title: 'Account Details', showActionButton: false,),
              const SizedBox(height: EasyRSizes.spaceBtwItems),
      
              EasyRProfileMenu(title: 'Name', value: controller.profiles.value.username ?? '', onPressed: () {},),
              EasyRProfileMenu(title: 'Username', value: controller.profileEmail.value, onPressed: () {},),
      
              const SizedBox(height: EasyRSizes.spaceBtwItems * 12),
              const Divider(),
              // const SizedBox(height: EasyRSizes.spaceBtwItems),

              // const EasyRAreaSectionHeading(title: 'Personal Infos', showActionButton: false),
              // const SizedBox(height: EasyRSizes.spaceBtwItems,),

              // EasyRProfileMenu(title: 'User ID', value: '486w4e', onPressed: () {},),
              // EasyRProfileMenu(title: 'E-mail', value: 'user-me@easyriz.com', onPressed: () {},),
              // EasyRProfileMenu(title: 'Phone Number', value: '15479 695 54', onPressed: () {},),
              // EasyRProfileMenu(title: 'Gender', value: 'Male', onPressed: () {},),
              // EasyRProfileMenu(title: 'Date of Birth', value: '19 Oct 2002', onPressed: () {},),

              // const Divider(),
              // const SizedBox(height: EasyRSizes.spaceBtwSections,),

              Center(
                // child: TextButton(
                //   onPressed: () => deleteAccountDialog(),
                //   child: const SizedBox(width: double.infinity / 3, child: ),
                // ),
                child: SizedBox(width: double.infinity / 4, child: ElevatedButton(onPressed: () => deleteAccountDialog(context), style: Theme.of(context).elevatedButtonTheme.style?.copyWith(backgroundColor: WidgetStateProperty.all(EasyRColors.error)), child: const Text('Delete Account'),)),     
                      
              )
            ],
          )
        ),
      ),
    );
  }
  void deleteAccountDialog(BuildContext context) {
    Get.defaultDialog(
      title: 'Delete Account',
      titleStyle: Theme.of(Get.context!).textTheme.headlineMedium!.apply(color: EasyRColors.error),
      middleText: 'Are you sure you want to delete this account? This action cannot be undone.',
      middleTextStyle: Theme.of(Get.context!).textTheme.bodyLarge!.apply(color: EasyRColors.darkerGrey, fontSizeDelta: 1.6),
      backgroundColor: EasyRColors.white,
      buttonColor: EasyRColors.error,
      radius: EasyRSizes.xs,
      textCancel: 'Cancel',
      textConfirm: 'Delete',
      // cancel: SizedBox(width: 100, child: ElevatedButton(onPressed: () => Get.back(), style: Theme.of(Get.context!).iconButtonTheme.style, child: const Text('Cancels'))),
      // confirm: SizedBox(width: 100, child: ElevatedButton(onPressed: () => const DeleteAccountWidget(), style: Theme.of(Get.context!).iconButtonTheme.style, child: const Text('Confirms'))),
      onConfirm: () {
        context.read<AuthBloc>().add(AuthDeleteAccount());
        Get.offAllNamed(BaseRoutes.appHome);      
      },
      onCancel: () => {},
    );
  }
}


