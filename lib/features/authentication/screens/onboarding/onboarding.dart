import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/authentication/screens/onboarding/responsive/onboarding_desktop_tablet.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      useLayout: false, desktop: OnboardingDesktopTablet(),
    );
  }
}