import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/layouts/botton_navigation_menu.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/common/widgets/layouts/wide_screen_wrapper.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/shimmers/vertical_product_shimmer.dart';
import 'package:easyriz/features/frontshop/controllers/favourite_controller.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/cloud_helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../common/widgets/products/card/product_card_vertical.dart';
import '../home/home.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouritesController());
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('wishlist'),
            style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          EasyRCircularIcon(
              icon: Iconsax.add, onPressed: () => Get.to(const HomeScreen()))
        ],
      ),
      body: EasyRWideScreenWrapper(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
          child: Column(
            children: [
              Obx(
                () => FutureBuilder(
                  future: controller.favouriteProducts(),
                  builder: (context, asyncSnapshot) {

                    final emptyWidget = EasyRAnimationLoaderWidget(
                      text: 'Wishlist is empty ...',
                      animation: EasyRImages.packageAnimation,
                      showAction: true,
                      actionText: 'Create some wishes',
                      onActionPressed: () => Get.off(() => const BottomNavigationMenu()),
                    );

                    const loader = EasyRVerticalProductShimmer(itemCount: 6);
                    final widget = EasyRCloudHelperFunctions.checkMultiRecordState(snapshot: asyncSnapshot, loader: loader, nothingFound: emptyWidget);
                    if (widget != null) {
                      return widget;
                    }
                    if (asyncSnapshot.hasError) {
                      return Center(child: Text('Error: ${asyncSnapshot.error}'));
                    }
                    final products = asyncSnapshot.data as List<ProductModel>;
                    return EasyRGridLayout(itemCount: products.length, itemBuilder: (_, index) => EasyRProductCardVertical(product: products[index],));
                  }
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
