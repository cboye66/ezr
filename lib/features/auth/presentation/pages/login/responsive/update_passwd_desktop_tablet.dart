import 'package:easyriz/common/widgets/design/login_template.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/update_passwd_form.dart';
import 'package:flutter/material.dart';


class UpdatePasswdDesktopTablet extends StatelessWidget {
  const UpdatePasswdDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyRLoginTemplate(
      child: UpdatingPasswdForm()
    );
  }
}
