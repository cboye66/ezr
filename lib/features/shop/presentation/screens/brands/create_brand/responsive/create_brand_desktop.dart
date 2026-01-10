import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/create_brand/widgets/create_brand_form.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CreateBrandDesktopScreen extends StatelessWidget {
  const CreateBrandDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(
                heading: AppLocalizations.of(context)!.nBrands('create'), 
                breadcrumbItems: [BaseRoutes.brands, AppLocalizations.of(context)!.nBrands('create')]
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              const CreateBrandForm(),
            ],
          ),
        ),
      ),
    );
  }
}