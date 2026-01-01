import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/personalization/screens/settings/widgets/settings_form.dart';
import 'package:easyriz/features/personalization/screens/settings/widgets/settings_image_meta.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SettingsMobileScreen extends StatelessWidget {
  const SettingsMobileScreen({super.key});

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
              EasyRBreadcrumbsWithHeader(heading: 'Settings', breadcrumbItems: ['Settings']),
              SizedBox(height: EasyRSizes.spaceBtwSections),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SettingsImageAndMeta(),

                  SizedBox(height: EasyRSizes.spaceBtwSections),
                  SettingsForm()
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