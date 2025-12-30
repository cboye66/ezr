import 'package:easyriz/features/authentication/controllers/onboarding_controller.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingDotNavigation extends StatelessWidget {
  const OnboardingDotNavigation({
    super.key,
  });
  

  @override
  Widget build(BuildContext context) {
    final controller = OnboardingController.instance;
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Positioned(
      bottom: EasyRDeviceUtils.getBottomNavigationBarHeight(),
      left: EasyRSizes.defaultSpace,
    
      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: ExpandingDotsEffect(
          dotHeight: 8,
          dotWidth: 20,
          spacing: 5,
          activeDotColor: dark ? EasyRColors.light : EasyRColors.dark,
        ),

        // effect: WormEffect( //SlideEffect(
        //   dotHeight: 8,
        //   dotWidth: 20,
        //   spacing: 9,
        //   activeDotColor: dark ? EasyRColors.light : EasyRColors.dark,
        // ),
      ),
    );
  }
}