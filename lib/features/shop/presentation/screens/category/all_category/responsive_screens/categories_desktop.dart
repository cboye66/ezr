import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/features/shop/controllers/category/category_controller.dart';
import 'package:easyriz/features/shop/presentation/screens/category/all_category/widget/category_table.dart'; // Add this import
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:get/get.dart';

import '../../../../../../../l10n/app_localizations.dart';

class CategoriesDesktopScreen extends StatelessWidget {
  const CategoriesDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            EasyRBreadcrumbsWithHeader(
                heading:
                    AppLocalizations.of(context)!.nSideBarItems('categories'),
                breadcrumbItems: [
                  AppLocalizations.of(context)!.nSideBarItems('categories')
                ]),
            const SizedBox(height: EasyRSizes.spaceBtwSections),

            // The table layout for categories
            EasyRoundedContainer(
              child: Column(
                children: [
                  EasyRTableHeader(
                    buttonText:
                        AppLocalizations.of(context)!.nCategories('new'),
                    onPressed: () => Get.toNamed(BaseRoutes.createCategory),
                    searchTextController: controller.searchTextController,
                    searchOnChanged: (query) => controller.searchQuery(query),
                  ),
                  const SizedBox(
                    height: EasyRSizes.spaceBtwItems,
                  ),

                  // Example Tables rows
                  Obx(() {
                    if (controller.isLoading.value)
                      return EasyRAnimationLoaderWidget(
                          animation: EasyRImages.packageAnimation,
                          text: AppLocalizations.of(context)!.nCategories('0'),
                          height: 200,
                          width: 200); //const EasyRLoaderAnimation();
                    return const CategoryTable();
                  }) // Add const here
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
