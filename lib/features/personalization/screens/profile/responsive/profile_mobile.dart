import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/personalization/screens/profile/widgets/image_meta.dart';
import 'package:easyriz/features/personalization/screens/profile/widgets/profile_form.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProfileMobileScreen extends StatelessWidget {
  const ProfileMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add your desktop profile screen widgets here
              EasyRBreadcrumbsWithHeader(heading: 'Profile', breadcrumbItems: ['Profile']),
              SizedBox(height: EasyRSizes.spaceBtwSections),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImageAndMeta(),

                  SizedBox(height: EasyRSizes.spaceBtwSections),
                  ProfileForm()
                  //),
                ],
              )
            ],
          ),
        ),
      )
    );
  }
}