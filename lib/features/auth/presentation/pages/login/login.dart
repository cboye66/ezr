import 'package:easyriz/common/widgets/design/responsive_design.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/email_verify_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/email_verify_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/forgot_passwd_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/forgot_passwd_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/login_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/login_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/reset_passwd_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/reset_passwd_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/signup_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/signup_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/update_passwd_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/update_passwd_mobile.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/user_policy_desktop_tablet.dart';
import 'package:easyriz/features/auth/presentation/pages/login/responsive/user_policy_mobile.dart';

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


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: SignUpDesktopTablet(), mobile: SignUpMobile(),
    );
  }
}

class EmailVerifyScreen extends StatelessWidget {
  const EmailVerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: EmailVerifyDesktopTablet(), mobile: EmailVerifyMobile(),
    );
  }  
}

class UserPolicyScreen extends StatelessWidget {
  const UserPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate2(
      useLayout: false, desktop: UserPolicyDesktopTablet(), mobile: UserPolicyMobile(),
    );
  }  
}

class ForgotPasswdScreen extends StatelessWidget {
  const ForgotPasswdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: ForgotPasswdDesktopTablet(), mobile: ForgotPasswdMobile(),
    );
  }
}

class UpdatePasswdScreen extends StatelessWidget {
  const UpdatePasswdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: UpdatePasswdDesktopTablet(), mobile: UpdatePasswdMobile(),
    );
  }
}

class ResetPasswdScreen extends StatelessWidget {
  const ResetPasswdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EResponsiveTemplate(
      useLayout: false, desktop: ResetPasswdDesktopTablet(), mobile: ResetPasswdMobile(),
    );
  }
}
