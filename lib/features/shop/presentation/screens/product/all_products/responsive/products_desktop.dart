import 'package:easyriz/common/widgets/breadcrumbs/breadcrumbs_with_header.dart';
import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/data_table/table_header.dart';
import 'package:easyriz/features/shop/presentation/screens/product/all_products/table/product_table.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsDesktopScreen extends StatelessWidget {
  const ProductsDesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const EasyRBreadcrumbsWithHeader(heading: 'Products', breadcrumbItems: ['Products Screen']),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
                
              EasyRoundedContainer(
                child: Column(
                  children: [
                    EasyRTableHeader(
                      buttonText: 'Add Products', onPressed: () => Get.toNamed(BaseRoutes.createProduct),
                      
                    ),
                    const SizedBox(height: EasyRSizes.spaceBtwItems),
                    const ProductTable(),
                  ],
                )
              )
            ],
          )
        )
      )
    );
  }
}