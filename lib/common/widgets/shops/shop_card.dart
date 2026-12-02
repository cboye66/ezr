import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/features/frontshop/controllers/shop_controller.dart';
import 'package:easyriz/features/personalization/models/settings/setting_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRShopCard extends StatelessWidget {
  const EasyRShopCard({
    super.key, this.showBorder = true, this.onTap, required this.shop
  });

  final SettingsModel shop;
  final bool showBorder;
  final void Function()? onTap;

  void _showLogoDialog(BuildContext context, String? logoUrl) {
    if (logoUrl == null || logoUrl.isEmpty) return;
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(EasyRSizes.md),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: InteractiveViewer(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg),
              child: Image.network(logoUrl, fit: BoxFit.contain),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shopController = FrontShopController.instance;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
      child: EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: GestureDetector(
                onTap: () => _showLogoDialog(context, shop.businessLogo),
                child: EasyRCircularImage(
                  image: shop.businessLogo,
                  imageType: ImageType.network,
                  backgroundColor: Colors.transparent,
                  overlayColor: null,
                ),
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 4),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  EasyRShopTitleWithVerifiedIcon(title: shop.businessName, shopTextSize: TextSizes.medium),
                  Obx(() {
                    final count = shopController.shopProductCounts[shop.userId] ?? 0;
                    final avg = shopController.shopAverageRatings[shop.userId];
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$count products',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        if (avg != null && avg > 0) ...[
                          const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                          const Icon(Iconsax.star5, color: Colors.amber, size: 14),
                          const SizedBox(width: 2),
                          Text(
                            avg.toStringAsFixed(1),
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ],
                      ],
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    ), // GestureDetector
    );  // MouseRegion
  }
}
