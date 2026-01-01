import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/features/shop/presentation/screens/brands/all_brands/table/brand_table.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BrandsDesktopScreen extends StatelessWidget {
  const BrandsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(heading: 'Brands', breadcrumbItems: ['Brands']),
              // Your desktop layout widgets go here
              const SizedBox(height: EasyRSizes.spaceBtwSections,),
              EasyRoundedContainer(
                child: Column(
                  children: [
                    EasyRTableHeader(buttonText: 'New Brand', onPressed: () => Get.toNamed(BaseRoutes.createBrand)),
                    const SizedBox(height: EasyRSizes.spaceBtwSections,),

                    const BrandTable(),

                    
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