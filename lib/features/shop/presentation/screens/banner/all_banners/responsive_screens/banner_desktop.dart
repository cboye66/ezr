import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/table/data_table.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

import '../../../../../../../routes/base_routes.dart';

class BannerDesktopScreen extends StatelessWidget {
  const BannerDesktopScreen({super.key});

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
              const EasyRBreadcrumbsWithHeader(
                  heading: 'Banner', breadcrumbItems: ['Banner']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),

              EasyRoundedContainer(
                  child: Column(
                children: [
                  // Add table header and banner table here
                  EasyRTableHeader(
                    buttonText: 'Create New Banner',
                    onPressed: () => Get.toNamed(BaseRoutes.createBanner),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  const BannersTable(),
                ],
              ))
            ],
          ),
        ),
      ),
    );
  }
}
