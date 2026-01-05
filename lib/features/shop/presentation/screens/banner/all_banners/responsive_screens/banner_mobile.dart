import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/features/shop/presentation/screens/banner/all_banners/table/data_table.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../../../common/widgets/containers/rounded_container.dart';

import '../../../../../../../common/widgets/data_table/table_header.dart';
import '../../../../../../../routes/base_routes.dart';
import '../../../../../../../utils/constants/sizes.dart';

class BannerMobileScreen extends StatelessWidget {
  const BannerMobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(
                  heading: 'Banners', breadcrumbItems: ['Banners']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              EasyRoundedContainer(
                  child: Column(
                children: [
                  EasyRTableHeader(
                    buttonText: 'New Banner',
                    onPressed: () => Get.toNamed(BaseRoutes.createBanner),
                  ),
                  const SizedBox(height: EasyRSizes.spaceBtwItems),
                  const BannersTable(),
                ],
              )
              ),
            ],
          ),
        ),
      )
    );
  }
}
