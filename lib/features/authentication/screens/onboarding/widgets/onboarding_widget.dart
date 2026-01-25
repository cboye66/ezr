import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class OnboardingPageWidget extends StatelessWidget {
  const OnboardingPageWidget(this.image, this.title, this.subtitle, {
    super.key,
  });
  final String image, title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            width: EasyRHelperFunctions.screenWidth() < 800 ? EasyRHelperFunctions.screenWidth() * 0.8 : 700,
            height: EasyRHelperFunctions.screenWidth() < 800 ? EasyRHelperFunctions.screenHeight() * 0.6 : 600,
            image: AssetImage(image),
          ),
          Text(title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
          const SizedBox(height: EasyRSizes.spaceBtwItems),
          Text(subtitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}