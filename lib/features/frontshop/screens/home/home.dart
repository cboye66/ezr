import 'package:easyriz/common/widgets/containers/primary_header_container.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/products/product_card_vertical.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/screens/home/widgets/home_appbar.dart';
import 'package:easyriz/features/frontshop/screens/home/widgets/home_categories.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import 'widgets/promo_slider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [
          const EasyRPrimaryHeaderContainer(
              //child: Container(),
              child: Column(
            children: [
              EasyRHomeAppBar(),
              SizedBox(height: EasyRSizes.spaceBtwSections / 2),
              EasyRSearchContainer(
                text: 'Search here ...',
              ),
              SizedBox(height: EasyRSizes.spaceBtwSections),
              Padding(
                padding: EdgeInsetsGeometry.only(
                    left: EasyRSizes.defaultSpace * 0.7),
                child: Column(
                  children: [
                    EasyRAreaSectionHeading(
                        title: 'Popular Categories',
                        textColor: EasyRColors.white,
                        showActionButton: false),
                    SizedBox(height: EasyRSizes.spaceBtwItems),
                    HomeCategories()
                  ],
                ),
              ),
            ],
          )),
          Padding(
            padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
            child: Column(children: [
              const EasyRPromoSlider(
                banners: [
                  EasyRImages.promoBanner1,
                  EasyRImages.promoBanner2,
                  EasyRImages.promoBanner3
                ],
              ),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              GridView.builder(
                itemCount: 4,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: EasyRSizes.gridViewSpacing,
                  crossAxisSpacing: EasyRSizes.gridViewSpacing,
                  mainAxisExtent: 340,
                ),
                itemBuilder: (_, index) => const EasyRProductCardVertical(),
              )
            ]),
          )
        ],
      )),
    );
  }
}
