import 'package:easyriz/common/styles/spacing_styles.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({
    super.key,
    required this.title,
    this.subtitle,
    this.image,
    this.onPressed,
    this.buttonText = 'Continue',
    this.showButton = true,
  });

  final String title;
  final String? subtitle;
  final String? image;
  final VoidCallback? onPressed;
  final String buttonText;
  final bool showButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EasyRSpacingStyle.paddingWithAppBarHeight * 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Success Animation
              Lottie.asset(
                image ?? EasyRImages.successfullyRegisterAnimation,
                width: MediaQuery.of(context).size.width * 0.6,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              /// Title
              Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              /// Subtitle
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.labelMedium,
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              /// Button
              if (showButton)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onPressed,
                    child: Text(buttonText),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
