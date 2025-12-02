import 'package:easyriz/common/widgets/design/login_template.dart';
import 'package:easyriz/features/authentication/screens/forgot_passwd/widgets/header_form.dart';
import 'package:flutter/material.dart';


class ForgotPasswdDesktopTablet extends StatelessWidget {
  const ForgotPasswdDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyRLoginTemplate(
      child: HeaderAndForm()
    );
  }
}
