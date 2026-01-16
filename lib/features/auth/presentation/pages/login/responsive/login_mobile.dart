import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/login_form.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/login_header.dart';
import 'package:easyriz/utils/constants/sizes.dart';


class LoginMobile extends StatelessWidget {
  const LoginMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRLoginHeader(title: EasyRTexts.loginTitle, subTitle: EasyRTexts.loginSubTitle,),
              EasyRLoginForm()
            ],
          )
        ),
      ),
    );
  }
}