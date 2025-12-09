import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/login_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/login_mobile.dart';

import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: LoginDesktopTablet(), mobile: LoginMobile(),
    );
  }
}