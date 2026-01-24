import 'package:easyriz/features/authentication/controllers/onboarding_controller.dart';
import 'package:easyriz/features/authentication/screens/onboarding/widgets/onboarding_dot_nav.dart';
import 'package:easyriz/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:easyriz/features/authentication/screens/onboarding/widgets/onboarding_widget.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class OnboardingDesktopTablet extends StatelessWidget {
  const OnboardingDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnboardingPageWidget(EasyRImages.worldBicycleDayBlue, EasyRTexts.onBoardingTitle1, EasyRTexts.onBoardingSubTitle1),
              OnboardingPageWidget(EasyRImages.ecommerceCheckout500NB, EasyRTexts.onBoardingTitle2, EasyRTexts.onBoardingSubTitle2),
              OnboardingPageWidget(EasyRImages.worldBicycleDayBlue, EasyRTexts.onBoardingTitle3, EasyRTexts.onBoardingSubTitle3),
            ],
          ),
          Positioned(
            top: EasyRDeviceUtils.getAppBarHeight(),
            right: EasyRSizes.defaultSpace,
            child: TextButton(
              onPressed: controller.skipOnboarding,
              child: Text("Skip", style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: EasyRColors.primary)),
            ),
          ),
          const OnboardingDotNavigation(),

          const OnboardingNextButton()
        ]
      )
    );
  }
}
