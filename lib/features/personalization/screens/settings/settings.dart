import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/personalization/screens/settings/responsive/settings_desktop.dart';
import 'package:easyriz/features/personalization/screens/settings/responsive/settings_mobile.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(desktop: SettingsDesktopScreen(), mobile: SettingsMobileScreen());
  }
}