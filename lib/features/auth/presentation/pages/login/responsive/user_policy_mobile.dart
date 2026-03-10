import 'package:easyriz/features/auth/presentation/pages/login/widgets/policy_content.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class UserPolicyMobile extends StatelessWidget {
  const UserPolicyMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return const 
    Scaffold(
      body: Padding(
        padding: EdgeInsets.all(0.0),
        child: PolicyContent(),
      ),
      // body: Padding(
      //   padding: EdgeInsets.all(EasyRSizes.defaultSpace),
      //   child: Column(
      //     children: [
      //       PolicyContent()
      //     ],
      //   )
      // ),
    );
  }
}