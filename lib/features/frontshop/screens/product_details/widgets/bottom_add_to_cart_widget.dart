import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRBottomAddToCart extends StatelessWidget {
  const EasyRBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Container(
      padding: const EdgeInsets.symmetric(
          vertical: EasyRSizes.defaultSpace / 2,
          horizontal: EasyRSizes.defaultSpace),
      decoration: BoxDecoration(
        color: dark ? EasyRColors.darkerGrey : EasyRColors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(EasyRSizes.md),
          topRight: Radius.circular(EasyRSizes.md),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const EasyRCircularIcon(
                icon: Iconsax.minus,
                backgroundColor: EasyRColors.darkGrey,
                width: 40,
                height: 40,
                color: EasyRColors.white,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              Text('2', style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              const EasyRCircularIcon(
                icon: Iconsax.add,
                backgroundColor: EasyRColors.black,
                width: 40,
                height: 40,
                color: EasyRColors.white,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(EasyRSizes.md),
              backgroundColor: EasyRColors.black,
              side: const BorderSide(),
            ),
            child: Text(AppLocalizations.of(context)!.nFrontshop('addToCart')),
          ),
        ],
      ),
    );
  }
}
