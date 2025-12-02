import 'package:easyriz/common/widgets/design/login_template.dart';
import 'package:easyriz/features/authentication/screens/reset_passwd/widgets/reset_password.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ResetPasswdDesktopTablet extends StatelessWidget {
  const ResetPasswdDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    //final email = Get.arguments ?? '';
    
    return const EasyRLoginTemplate(
      child: ResetPassword()
    );
  }
}
