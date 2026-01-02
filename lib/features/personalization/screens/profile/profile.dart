import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/personalization/screens/profile/responsive/profile_desktop.dart';
import 'package:easyriz/features/personalization/screens/profile/responsive/profile_mobile.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(desktop: ProfileDesktopScreen(), mobile: ProfileMobileScreen());
  }
}