import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/layouts/sidebars/menus/menu_item_one.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';

class SidebarOne extends StatelessWidget {
  const SidebarOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer( 
      shape: const BeveledRectangleBorder(),
      child: Container(
        
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(width: 1, color: EasyRColors.grey)),
          color: EasyRColors.white
        ),
        child: const SingleChildScrollView(
          child: Column(
            children: [
              EasyRCircularImage(width: 80, height: 80, image: EasyRImages.whiteAppLogo, backgroundColor: Colors.transparent),
              SizedBox(height: EasyRSizes.spaceBtwSections),
              Padding(
                padding: EdgeInsets.all(EasyRSizes.sm),
                child: Column(
                  mainAxisSize:  MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Text("Menu", style: Theme.of(context).textTheme.bodySmall!.apply(letterSpacingDelta: 1.2)),
                    MenuItemOne(icon: Iconsax.home, route: BaseRoutes.dashboard, itemName: "Dashboard"),
                    MenuItemOne(icon: Iconsax.image, route: BaseRoutes.media, itemName: "Media"),
                    MenuItemOne(icon: Iconsax.category_2, route: BaseRoutes.categories, itemName: "Categories"),
                    MenuItemOne(icon: Iconsax.house, route: BaseRoutes.product, itemName: "Products"),
                    MenuItemOne(icon: Iconsax.bucket, route: BaseRoutes.orders, itemName: "Orders"),
                    MenuItemOne(icon: Iconsax.people, route: BaseRoutes.tenants, itemName: "Tenants"),
                    MenuItemOne(icon: Iconsax.cards5, route: BaseRoutes.payments, itemName: "Payments"),
                    MenuItemOne(icon: Iconsax.activity, route: BaseRoutes.maintenance, itemName: "Maintenance")
                  ],
                ),  
              )
            ],
          ),
        ),
      ),
    );
  }

}

