import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/models/brands/brand_model.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/edit_brand/widgets/edit_brand_form.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EditBrandDesktopScreen extends StatelessWidget {
  const EditBrandDesktopScreen({super.key, required this.brand});

  final BrandModel brand;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRBreadcrumbsWithHeader(returnToPreviousScreen: true, heading: AppLocalizations.of(context)!.save, breadcrumbItems: [BaseRoutes.brands, AppLocalizations.of(context)!.nBrands('update'),]),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              EditBrandForm(brand: brand),
            ],
          ),
        ),
      ),
    );
  }
}