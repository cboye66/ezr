import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops_products.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBrandsShopsScreen extends StatelessWidget {
  const AllBrandsShopsScreen({super.key, this.showBackArrow = false});

  final bool showBackArrow;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text('Brands and Shops', style: Theme.of(context).textTheme.headlineMedium,), 
        showBackArrow: showBackArrow,
        actions: showBackArrow ? [] : [
          EasyRCartCounterIcon(iconColor: EasyRColors.black, onPressed: (){})
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              const EasyRAreaSectionHeading(title: 'Brands', showActionButton: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              EasyRGridLayout(
                itemCount: 6,
                mainAxisExtent: 80, 
                itemBuilder: (context, index) => EasyRBrandCard(
                  showBorder: true, onTap:() => 
                  Get.to(
                    () => const BrandsShopsProducts(), 
                    transition: Transition.zoom, 
                    duration: const Duration(milliseconds: 300)
                  )
                )
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections * 1.2),


              const EasyRAreaSectionHeading(title: 'Shops', showActionButton: false),
              const SizedBox(height: EasyRSizes.spaceBtwItems),

              EasyRGridLayout(
                itemCount: 8,
                mainAxisExtent: 80, 
                itemBuilder: (context, index) => EasyRBrandCard(
                  showBorder: true, onTap:() => 
                  Get.to(
                    () => const BrandsShopsProducts(), 
                    transition: Transition.zoom, 
                    duration: const Duration(milliseconds: 300)
                  )
                )
              )

            ],
          ), 
        ),
      ),
    );
  }
}