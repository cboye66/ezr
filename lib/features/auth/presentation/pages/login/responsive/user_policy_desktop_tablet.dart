import 'package:easyriz/common/widgets/design/login_template.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/policy_content.dart';
import 'package:flutter/material.dart';

class UserPolicyDesktopTablet extends StatelessWidget {
  const UserPolicyDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyRLoginTemplate(
      child: Column(
        children: [
          PolicyContent()
        ]
      )
    );
  }
}
