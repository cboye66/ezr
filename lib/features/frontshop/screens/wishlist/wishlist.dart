import 'package:easyriz/common/widgets/appbar/appbar.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/layouts/grid_layout.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/sizes.dart';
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
    return Scaffold(
      appBar: EasyRAppBar(
        title: Text(AppLocalizations.of(context)!.nFrontshop('wishlist'),
            style: Theme.of(context).textTheme.headlineMedium),
        actions: [
          EasyRCircularIcon(
              icon: Iconsax.add, onPressed: () => Get.to(const HomeScreen()))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(EasyRSizes.defaultSpace),
        child: Column(
          children: [
            EasyRGridLayout(
                itemCount: 7,
                itemBuilder: (_, index) => EasyRProductCardVertical(
                      product: ProductModel.empty(),
                    ))
          ],
        ),
      ),
    );
  }
}
