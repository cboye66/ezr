import 'package:easyriz/features/auth/presentation/pages/login/widgets/update_passwd_form.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UpdatePasswdMobile extends StatelessWidget {
  const UpdatePasswdMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: UpdatingPasswdForm()
        ),
      ),
    );
  }
}