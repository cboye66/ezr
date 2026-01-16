import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/create_banner/widgets/create_banner_form.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../../../routes/base_routes.dart';

class CreateBannerDesktopScreen extends StatelessWidget {
  const CreateBannerDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add your desktop layout here
              EasyRBreadcrumbsWithHeader(
                  heading: AppLocalizations.of(context)!.nBanners('create'),
                  breadcrumbItems: [BaseRoutes.banners, AppLocalizations.of(context)!.nBanners('create')]),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              const CreateBannerForm(),
            ],
          ),
        ),
      ),
    );
  }
}
