import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/containers/primary_header_container.dart';
import 'package:easyriz/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:easyriz/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:easyriz/features/frontpersonalization/screens/profile/front_profile.dart';
import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:package_info_plus/package_info_plus.dart';

class FrontSettingsScreen extends StatelessWidget {
  const FrontSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SettingsController.instance; // Get.put(SettingsController());
    controller.onInit();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            EasyRPrimaryHeaderContainer(
              child: Column(
                children: [
                  EasyRAppBar(title: Text('Account', style: Theme.of(context).textTheme.headlineMedium!.apply(color: EasyRColors.white))),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  EasyRUserProfileTile(onPressed: () => Get.to(() => const FrontProfileScreen())),
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                ],
              )
            ),
            
            Padding(
              padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EasyRAreaSectionHeading(title: 'My Easyriz', showActionButton: false,),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),

                  EasyRSettingsMenuTile(icon: Iconsax.safe_home, title: 'My Addresses', subTitle: 'Setting delivery address', onTap: () => Get.toNamed(BaseRoutes.addresses),),
                  EasyRSettingsMenuTile(icon: Iconsax.shopping_cart, title: 'My Cart', subTitle: 'Manage items in cart', onTap: () => Get.toNamed(BaseRoutes.cartItems),),
                  EasyRSettingsMenuTile(icon: Iconsax.bag_tick, title: 'My Orders', subTitle: 'Track your order status and history', onTap: () => Get.toNamed(BaseRoutes.userOrders),),
                  // EasyRSettingsMenuTile(icon: Iconsax.bank, title: 'Bank account', subTitle: 'Balance to registered account', onTap: () {},),
                  // EasyRSettingsMenuTile(icon: Iconsax.discount_shape, title: 'My Coupons', subTitle: 'Check available coupons', onTap: () {},),
                  // EasyRSettingsMenuTile(icon: Iconsax.notification, title: 'Notifications', subTitle: 'Set notifications', onTap: () {},),
                  // EasyRSettingsMenuTile(icon: Iconsax.security_card, title: 'Account Privacy', subTitle: 'Manage account privacy', onTap: () {},),

                  // App Settings
                  // const SizedBox(height: EasyRSizes.spaceBtwSections),
                  // const EasyRAreaSectionHeading(title: 'App Settings', showActionButton: false,),

                  // const SizedBox(height: EasyRSizes.spaceBtwItems),
                  // EasyRSettingsMenuTile(
                  //   icon: Iconsax.location, 
                  //   title: 'Geolocation', subTitle: 'Set recommendation based on location', 
                  //   trailing: Switch(value: true, onChanged: (value) {},),
                  // ),
                  // EasyRSettingsMenuTile(
                  //   icon: Iconsax.security_user, 
                  //   title: 'Safe Mode', subTitle: 'Search result is save for all ages', 
                  //   trailing: Switch(value: false, onChanged: (value) {},),
                  // ),
                  // EasyRSettingsMenuTile(
                  //   icon: Iconsax.image, 
                  //   title: 'Image Quality', subTitle: 'Set image quality to seen', 
                  //   trailing: Switch(value: false, onChanged: (value) {},),
                  // ),             


                  // -- Mode Switch Button
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  Obx(
                    () => controller.settings.value.userRole!.isNotEmpty && controller.settings.value.userRole != 'viewer' ?
                    
                      SizedBox(
                        width: kIsWeb ? EasyRSizes.buttonWidth * 2 : double.infinity,
                        //child: ElevatedButton(onPressed: () => Get.offAll(() => const DashboardScreen()), style: Theme.of(context).iconButtonTheme.style, child: const Text('Go to my shop'),),
                        child: ElevatedButton(onPressed:  () => controller.settings.value.userRole != 'viewer' ? 
                        Get.offAndToNamed(BaseRoutes.dashboard) : null, style: controller.settings.value.userRole != 'viewer' ? 
                        Theme.of(context).iconButtonTheme.style : null, child: const Text('Go to my shop'),),
                        //child: ElevatedButton(onPressed: () => Get.to(() => const DashboardScreen()), style: Theme.of(context).iconButtonTheme.style, child: const Text('Switch to my shop'),),
                      ) : const SizedBox.shrink(), //Text('${controller.settings.value.userRole.toString()}'),
                    ),

                  // -- Logout Button
                  const SizedBox(height: EasyRSizes.spaceBtwSections),
                  
                  Obx(
                    () => Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: kIsWeb ? EasyRSizes.buttonWidth * 2 : EasyRDeviceUtils.getScreenWidth(context) / 2,
                            child: controller.settings.value.userRole!.isNotEmpty ? const LogoutWidget()
                              : ElevatedButton(onPressed: () => Get.toNamed(BaseRoutes.login), style: Theme.of(context).iconButtonTheme.style, child: const Text('Sign In'),     
                            ),
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.spaceBtwItems),
                        Expanded(
                          child: SizedBox(
                            width: kIsWeb ? EasyRSizes.buttonWidth * 2 : EasyRDeviceUtils.getScreenWidth(context) / 2,
                            child: controller.settings.value.userRole!.isNotEmpty ? const SizedBox.shrink()
                              : ElevatedButton(onPressed: () => Get.toNamed(BaseRoutes.signUp), style: Theme.of(context).iconButtonTheme.style, child: const Text('Sign Up'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: EasyRSizes.spaceBtwSections * 2),

                  FutureBuilder<PackageInfo>(
                    future: PackageInfo.fromPlatform(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final packageInfo = snapshot.data!;
                        return Text(
                          'App Version: ${packageInfo.version} (Build: ${packageInfo.buildNumber})',
                        );
                      }
                      return const CircularProgressIndicator();
                    },
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwSections / 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class LogoutWidget extends StatelessWidget {
  const LogoutWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      builder: (context, state) {
        return ElevatedButton(onPressed: () {
          context.read<AuthBloc>().add(AuthSignOut());
          Get.offAllNamed(BaseRoutes.appHome);
        }, style: Theme.of(context).iconButtonTheme.style, child: const Text('Logout'),     
                            );
      },
      listener: (context, state) {},
    );
  }
}

