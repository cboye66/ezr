import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/models/categories/category_model.dart';
import 'package:easyriz/features/shop/presentation/screens/category/edit_category/widgets/edit_category_form.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../../../../l10n/app_localizations.dart';

class EditCategoryDesktopScreen extends StatelessWidget {
  const EditCategoryDesktopScreen({super.key, required this.category});

  final CategoryModel category;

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
                heading: AppLocalizations.of(context)!.nCategories('update'),
                breadcrumbItems: [
                  BaseRoutes.categories,
                  AppLocalizations.of(context)!.nCategories('update')
                ]),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            // Form for Creating Category
            EditCategoryForm(
              category: category,
            ),
          ],
        ),
      ),
    ));
  }
}
