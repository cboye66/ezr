import 'package:easyriz/features/authentication/screens/reset_passwd/widgets/reset_password.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ResetPasswdMobile extends StatelessWidget {
  const ResetPasswdMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: ResetPassword()
        ),
      ),
    );
  }
}