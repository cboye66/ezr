import 'package:easyriz/features/personalization/controllers/settings/setting_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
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
    final controller = SettingsController.instance;
    // controller.onInit();
    return Drawer( 
      shape: const BeveledRectangleBorder(),
      child: Container(
        
        decoration: const BoxDecoration(
          border: Border(right: BorderSide(width: 1, color: EasyRColors.grey)),
          color: EasyRColors.white
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: EasyRSizes.defaultSpace * 2) ,
              const EasyRCircularImage(width: 80, height: 80, image: EasyRImages.whiteAppLogo, backgroundColor: Colors.transparent),
              const SizedBox(height: EasyRSizes.spaceBtwSections),
              Padding(
                padding: const EdgeInsets.all(EasyRSizes.sm),
                child: Column(
                  mainAxisSize:  MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const MenuItemOne(icon: Iconsax.home, route: BaseRoutes.dashboard, itemName: "Dashboard"),
                    MenuItemOne(icon: Iconsax.image, route: BaseRoutes.media, itemName: AppLocalizations.of(context)!.nSideBarItems('media')),
                    controller.settings.value.userRole == 'admin' ? MenuItemOne(icon: Iconsax.category_2, route: BaseRoutes.categories, itemName: AppLocalizations.of(context)!.nSideBarItems('categories')) : const SizedBox.shrink(),
                    controller.settings.value.userRole == 'admin' ? MenuItemOne(icon: Iconsax.tag, route: BaseRoutes.banners, itemName: AppLocalizations.of(context)!.nSideBarItems('banners')) : const SizedBox.shrink(),
                    MenuItemOne(icon: Iconsax.forward_item, route: BaseRoutes.products, itemName: AppLocalizations.of(context)!.nSideBarItems('products')),
                    MenuItemOne(icon: Iconsax.shopping_cart, route: BaseRoutes.orders, itemName: AppLocalizations.of(context)!.nSideBarItems('orders')),
                    controller.settings.value.userRole == 'admin' ? MenuItemOne(icon: Iconsax.dcube, route: BaseRoutes.brands, itemName: AppLocalizations.of(context)!.nSideBarItems('brands')) : const SizedBox.shrink(),
                    controller.settings.value.userRole == 'admin' ? MenuItemOne(icon: Iconsax.people, route: BaseRoutes.customers, itemName: AppLocalizations.of(context)!.nSideBarItems('customers')) : const SizedBox.shrink(),
                    const SizedBox(height: EasyRSizes.spaceBtwSections * 1.5),
                    const Divider(color: EasyRColors.buttonPrimary),
                    MenuItemOne(icon: Iconsax.profile_circle, route: BaseRoutes.profile, itemName: AppLocalizations.of(context)!.nSideBarItems('profile')),
                    MenuItemOne(icon: Iconsax.setting_2, route: BaseRoutes.settings, itemName: AppLocalizations.of(context)!.nSideBarItems('settings')),
                    MenuItemOne(icon: Iconsax.back_square, route: BaseRoutes.appHome, itemName: AppLocalizations.of(context)!.nSideBarItems('Switch to Buyer')),
                    MenuItemOne(icon: Iconsax.logout, route: BaseRoutes.logout, itemName: AppLocalizations.of(context)!.nSideBarItems('logout')),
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

