import 'package:easyriz/features/frontpersonalization/screens/settings/front_settings.dart';
import 'package:easyriz/features/frontshop/screens/all_shops/front_shops.dart';
import 'package:easyriz/features/frontshop/screens/brands_shops/brands_shops.dart';
import 'package:easyriz/features/frontshop/screens/home/home.dart';
import 'package:easyriz/features/frontshop/screens/store/store.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../features/frontshop/screens/wishlist/wishlist.dart';

class BottomNavigationMenu extends StatelessWidget {
  const BottomNavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = EasyRHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 70,
          elevation: 0.5,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) => controller.selectedIndex.value = index,
          backgroundColor: darkMode ? EasyRColors.black : Colors.white,
          indicatorColor: darkMode ? EasyRColors.primary.withAlpha(250) : EasyRColors.primary.withAlpha(100),
          indicatorShape: const StarBorder.polygon(sides: 12, squash: 0.1 ),
          destinations: const [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.lifebuoy), label: 'Brands'),
            NavigationDestination(icon: Icon(Iconsax.gallery_favorite), label: 'Favorites'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Shops'),
            NavigationDestination(icon: Icon(Iconsax.user_octagon), label: 'You'),
          ]
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [ 
    const HomeScreen(), 
    const StoreScreen(),
    const FavouriteScreen(),
    //const AllBrandsShopsScreen(),
    const AllFrontShopsScreen(),
    const FrontSettingsScreen(),
  ];
}