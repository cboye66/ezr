import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/personalization/screens/profile/widgets/profile_image_meta.dart';
import 'package:easyriz/features/personalization/screens/profile/widgets/profile_form.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProfileMobileScreen extends StatelessWidget {
  const ProfileMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add your desktop profile screen widgets here
              EasyRBreadcrumbsWithHeader(
                heading: AppLocalizations.of(context)!.nSideBarItems('profile'), 
                breadcrumbItems: [AppLocalizations.of(context)!.nSideBarItems('profile')]
              ),              
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProfileImageAndMeta(),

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