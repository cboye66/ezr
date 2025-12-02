import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/authentication/screens/forgot_passwd/responsive/forgot_passwd_desktop_tablet.dart';
import 'package:easyriz/features/authentication/screens/forgot_passwd/responsive/forgot_passwd_mobile.dart';
import 'package:flutter/material.dart';

class ForgotPasswdScreen extends StatelessWidget {
  const ForgotPasswdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: ForgotPasswdDesktopTablet(), mobile: ForgotPasswdMobile(),
    );
  }
}