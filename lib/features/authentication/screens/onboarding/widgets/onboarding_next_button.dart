import 'package:easyriz/features/authentication/controllers/onboarding_controller.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OnboardingNextButton extends StatelessWidget {
  const OnboardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //final controller = Get.put(OnboardingController());
    final controller = OnboardingController.instance;
    return Positioned(
      bottom: EasyRDeviceUtils.getBottomNavigationBarHeight(),
      right: EasyRSizes.defaultSpace,
      child: ElevatedButton(
        onPressed: () => controller.goToNextPage(),
        style: ElevatedButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: Color.fromARGB(255, 104, 120, 214)
        ), 
        child: const Icon(Iconsax.arrow_right_3),
      ) 
    );
  }
}