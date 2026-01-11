import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/personalization/screens/settings/widgets/settings_form.dart';
import 'package:easyriz/features/personalization/screens/settings/widgets/settings_image_meta.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SettingsMobileScreen extends StatelessWidget {
  const SettingsMobileScreen({super.key});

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
                heading: AppLocalizations.of(context)!.nSideBarItems('settings'), 
                breadcrumbItems: [AppLocalizations.of(context)!.nSideBarItems('settings')]
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              const Column(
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