import 'package:easyriz/common/widgets/design/login_template.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/login_header.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/signup_form.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';

class SignUpDesktopTablet extends StatelessWidget {
  const SignUpDesktopTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return const EasyRLoginTemplate(
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EasyRLoginHeader(title: EasyRTexts.loginTitle, subTitle: EasyRTexts.loginSubTitle,),
          EasyRSignUpForm()
        ]
      )
    );
  }
}
