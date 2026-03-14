import 'package:easyriz/features/auth/presentation/pages/login/widgets/forgot_passwd_form.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ForgotPasswdMobile extends StatelessWidget {
  const ForgotPasswdMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: ForgotPasswdForm()
        ),
      ),
    );
  }
}