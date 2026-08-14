import 'package:easyriz/common/widgets/texts/brand_title_text.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRBrandTitleWithVerifiedIcon extends StatelessWidget {
  const EasyRBrandTitleWithVerifiedIcon({
    super.key,
    this.textColor,
    this.maxLines = 1,
    required this.title,
    this.iconColor = EasyRColors.primary,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: EasyRBrandTitleText(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize,
          ),
        ),
        const SizedBox(width: EasyRSizes.xs),
        Icon(Iconsax.verify5, color: iconColor, size: EasyRSizes.iconXs),
      ],
    );
  }
}

class EasyRShopTitleWithVerifiedIcon extends StatelessWidget {
  const EasyRShopTitleWithVerifiedIcon({
    super.key,
    this.textColor,
    this.maxLines = 1,
    required this.title,
    this.iconColor = EasyRColors.primary,
    this.textAlign = TextAlign.center,
    this.shopTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes shopTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Iconsax.verify5, color: iconColor, size: EasyRSizes.iconSm),
        const SizedBox(width: EasyRSizes.xs),
        Flexible(
          child: EasyRBrandTitleText(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: shopTextSize,
          ),
        ),       
      ],
    );
  }
}