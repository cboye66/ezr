import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/authentication/screens/reset_passwd/responsive/reset_passwd_desktop_tablet.dart';
import 'package:easyriz/features/authentication/screens/reset_passwd/responsive/reset_passwd_mobile.dart';
import 'package:flutter/material.dart';

class ResetPasswdScreen extends StatelessWidget {
  const ResetPasswdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: ResetPasswdDesktopTablet(), mobile: ResetPasswdMobile(),
    );
  }
}