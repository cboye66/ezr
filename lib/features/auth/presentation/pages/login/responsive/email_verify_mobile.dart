import 'package:easyriz/features/auth/presentation/pages/login/widgets/verification_pin.dart';

import 'package:flutter/material.dart';
import 'package:easyriz/features/auth/presentation/pages/login/widgets/login_header.dart';
import 'package:easyriz/utils/constants/sizes.dart';


class EmailVerifyMobile extends StatelessWidget {
  const EmailVerifyMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              EasyRLoginHeader(title: 'Email Verification', subTitle: 'Enter the pin sent to your email address'),
              VerificationPin()
            ],
          )
        ),
      ),
    );
  }
}