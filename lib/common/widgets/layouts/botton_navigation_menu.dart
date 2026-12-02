import 'package:easyriz/features/frontpersonalization/screens/settings/front_settings.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/front_shops.dart';
import 'package:easyriz/features/frontshop/screens/home/home.dart';
import 'package:easyriz/features/frontshop/screens/store/store.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../features/frontshop/screens/wishlist/wishlist.dart';

class BottomNavigationMenu extends StatelessWidget {
  const BottomNavigationMenu({super.key});

  static const _destinations = [
    (icon: Iconsax.home,            label: 'Home'),
    (icon: Iconsax.lifebuoy,        label: 'Brands'),
    (icon: Iconsax.gallery_favorite, label: 'Favorites'),
    (icon: Iconsax.shop,            label: 'Shops'),
    (icon: Iconsax.user_octagon,    label: 'You'),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = EasyRHelperFunctions.isDarkMode(context);
    final bgColor = darkMode ? EasyRColors.black : Colors.white;
    final indicatorColor = darkMode
        ? EasyRColors.primary.withAlpha(250)
        : EasyRColors.primary.withAlpha(100);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= EasyRSizes.tabletScreenSize;

        if (isWide) {
          return Scaffold(
            body: Obx(() => Row(
              children: [
                NavigationRail(
                  selectedIndex: controller.selectedIndex.value,
                  onDestinationSelected: (i) =>
                      controller.selectedIndex.value = i,
                  labelType: NavigationRailLabelType.all,
                  backgroundColor: bgColor,
                  indicatorColor: indicatorColor,
                  destinations: [
                    for (final d in _destinations)
                      NavigationRailDestination(
                        icon: Icon(d.icon),
                        label: Text(d.label),
                      ),
                  ],
                ),
                const VerticalDivider(thickness: 1, width: 1),
                Expanded(
                  child:
                      controller.screens[controller.selectedIndex.value],
                ),
              ],
            )),
          );
        }

        // Mobile — unchanged layout
        return Scaffold(
          bottomNavigationBar: Obx(
            () => NavigationBar(
              height: 70,
              elevation: 0.5,
              selectedIndex: controller.selectedIndex.value,
              onDestinationSelected: (i) =>
                  controller.selectedIndex.value = i,
              backgroundColor: bgColor,
              indicatorColor: indicatorColor,
              indicatorShape:
                  const StarBorder.polygon(sides: 12, squash: 0.1),
              destinations: [
                for (final d in _destinations)
                  NavigationDestination(
                    icon: Icon(d.icon),
                    label: d.label,
                  ),
              ],
            ),
          ),
          body: Obx(
            () => controller.screens[controller.selectedIndex.value],
          ),
        );
      },
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const StoreScreen(),
    const FavouriteScreen(),
    const AllFrontShopsScreen(),
    const FrontSettingsScreen(),
  ];
}
