import 'package:easyriz/features/auth/presentation/pages/login/widgets/policy_content.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UserPolicyMobile extends StatelessWidget {
  const UserPolicyMobile({super.key});

  // @override
  // Widget build(BuildContext context) {
  //   return const 
  //   Scaffold(
  //     body: Padding(
  //       padding: EdgeInsets.symmetric(vertical: 8.0),
  //       child: PolicyContent(),
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              PolicyContent()
            ],
          )
        ),
      ),
    );
  }  
}