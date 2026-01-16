import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/table/data_table.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

import '../../../../../../../l10n/app_localizations.dart';
import '../../../../../../../routes/base_routes.dart';
import '../../../../../controllers/banner/banner_controller.dart';

class BannerDesktopScreen extends StatelessWidget {
  const BannerDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add your desktop layout here
              EasyRBreadcrumbsWithHeader(
                  heading: AppLocalizations.of(context)!.nSideBarItems('banners'),
                  breadcrumbItems: [AppLocalizations.of(context)!.nSideBarItems('banners')]),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              EasyRoundedContainer(
                child: Column(
                  children: [
                    // Add table header and banner table here
                    EasyRTableHeader(
                      buttonText: AppLocalizations.of(context)!.nBanners('new'),
                      onPressed: () => Get.toNamed(BaseRoutes.createBanner),
                      searchTextController: controller.searchTextController,
                      searchOnChanged: (query) => controller.searchQuery(query),
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    Obx(() {
                      if (controller.isLoading.value)
                        return const EasyRLoaderAnimation();

                      return const BannersTable();
                    })
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
