import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRSearchContainer extends StatelessWidget {
  const EasyRSearchContainer({
    super.key, 
    required this.text, 
    this.icon = Iconsax.search_normal, 
    this.showBackground = true, 
    this.showBorder = true, 
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: EasyRSizes.defaultSpace),
  });
  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding, //const EdgeInsets.symmetric(horizontal: EasyRSizes.defaultSpace),
        child: Container(
          width: EasyRDeviceUtils.getScreenWidth(context),
          padding: const EdgeInsets.all(EasyRSizes.md),
          decoration: BoxDecoration(
            color: showBackground ? ( dark ? EasyRColors.dark : EasyRColors.white) : Colors.transparent,
            border: showBorder ? Border.all(color: EasyRColors.grey) : null,
            borderRadius: BorderRadius.circular(EasyRSizes.cardRadiusMd)
          ),
          child: Row(
            children: [
              Icon(icon, color: EasyRColors.darkerGrey),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Text(text, style: Theme.of(context).textTheme.titleMedium,)
            ],
          ),
        ),
      ),
    );
  }
}