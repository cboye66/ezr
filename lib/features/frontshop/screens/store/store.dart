import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/appbar/tabbar.dart';
import 'package:easyriz/common/widgets/brands/brand_card.dart';
import 'package:easyriz/common/widgets/containers/search_container.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/category_controller.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops.dart';
import 'package:easyriz/features/frontshop/screens/store/widgets/category_tab.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = FrontCategoryController.instance.featuredCategories;
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: EasyRAppBar(
          title: Text('Store', style: Theme.of(context).textTheme.headlineMedium),
          actions: [
            EasyRCartCounterIcon(iconColor: EasyRColors.black, onPressed: (){})
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [ 
              SliverAppBar(
                pinned: true,
                floating: true,
                backgroundColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.black : EasyRColors.white,
                expandedHeight: 430,
      
                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: EasyRSizes.spaceBtwItems),
                      const EasyRSearchContainer(text: '', showBackground: false, padding: EdgeInsets.zero),
                      const SizedBox(height: EasyRSizes.spaceBtwSections),
      
                      EasyRAreaSectionHeading(title: 'Featured Brands', onPressed: () => Get.to(() => const AllBrandsShopsScreen(showBackArrow: true), transition: Transition.zoom, duration: const Duration(milliseconds: 300))),
                      const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),
      
      
                      EasyRGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index){ 
                          return const EasyRBrandCard(showBorder: true);
                        }
                      ),
                    ]
                  )
                ),
      
                bottom: EasyRTabBar(
                  tabs: categories.map((element) => Tab(child: Text(element.name))).toList()
                  // tabs :[
                  //   Tab(child: Text('Sports')),
                  //   Tab(child: Text('Furniture')),
                  //   Tab(child: Text('Electronics')),
                  //   Tab(child: Text('Clothes')),
                  //   Tab(child: Text('Cosmetics')),                 
                  // ]
                ),
                  
              ),
            ];  
          }, 
          body: TabBarView(
            children: categories.map((category) => EasyRCategoryTab(category: category)).toList()
            // [
            //   EasyRCategoryTab(),
            //   EasyRCategoryTab(),
            //   EasyRCategoryTab(),
            //   EasyRCategoryTab(),
            //   EasyRCategoryTab(),
            // ]
          )
        )
      ),
    );
  }
}


