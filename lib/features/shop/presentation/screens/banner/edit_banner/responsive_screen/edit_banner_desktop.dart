import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/edit_banner/widgets/edit_banner_form.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../../../routes/base_routes.dart';
import '../../../../../models/banners/banner_model.dart';

class EditBannerDesktopScreen extends StatelessWidget {
  const EditBannerDesktopScreen({super.key, required this.banner});

  final BannerModel banner;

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
                heading: AppLocalizations.of(context)!.nBanners('update'),
                breadcrumbItems: [
                  BaseRoutes.banners,
                  AppLocalizations.of(context)!.nBanners('update')
                ]),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            EditBannerForm(banner: banner),
          ],
        ),
      ),
    ));
  }
}
