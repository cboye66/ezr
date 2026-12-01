import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/features/shop/controllers/product/product_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/features/shop/models/products/product_model.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../common/widgets/texts/product_title_text.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class EasyRProductMetaData extends StatelessWidget {
  const EasyRProductMetaData({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(ProductController()); // ProductController.instance;
    final salePercentage =
        controller.calculateSalePercentage(product.price, product.salePrice);
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (salePercentage != null && int.parse(salePercentage) > 0)
              EasyRoundedContainer(
                radius: EasyRSizes.sm,
                backgroundColor: EasyRColors.secondary.withAlpha(80),
                padding: const EdgeInsets.symmetric(
                    horizontal: EasyRSizes.sm, vertical: EasyRSizes.xs),
                child: Text(
                  '$salePercentage%',
                  style: Theme.of(context).textTheme.labelLarge!.apply(
                        color: EasyRColors.black,
                      ),
                ),
              ),
            if (salePercentage != null && int.parse(salePercentage) > 0)
              const SizedBox(width: EasyRSizes.spaceBtwItems),
            if (product.productType == ProductType.single.toString() &&
                product.salePrice > 0)
              Text('${product.currency} ${product.price}',
                  style: Theme.of(context).textTheme.titleSmall!.apply(
                        decoration: TextDecoration.lineThrough,
                      )),
            if (product.productType == ProductType.single.toString() &&
                product.salePrice > 0)
              const SizedBox(width: EasyRSizes.spaceBtwItems),
            EasyRProductPriceText(
              currencySign: '${product.currency} ',
              price: controller.getProductPrice(product),
              isLarge: true,
            ),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),
        EasyRProductTitleText(
          title: product.title,
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),
        Row(
          children: [
            EasyRProductTitleText(
                title: AppLocalizations.of(context)!.nFrontshop('status')),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 1.5),
            Text(controller.getProductStockStatus(product),
                style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems / 1.5),
        Row(
          children: [
            GestureDetector(
              onTap: () {
                final logoUrl = (product.shop != null
                    ? product.shop!.businessLogo
                    : product.brand?.image) ?? '';
                if (logoUrl.isEmpty) return;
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
              },
              child: EasyRCircularImage(
                image: product.shop != null ? product.shop!.businessLogo : product.brand != null ? product.brand!.image : '',
                width: 42,
                height: 42,
                imageType: ImageType.network,
                overlayColor: null,
              ),
            ),
            product.shop != null
                ? EasyRShopTitleWithVerifiedIcon(title: product.shop!.businessName)
                : EasyRBrandTitleWithVerifiedIcon(
              title: product.brand != null ? product.brand!.name : '',
              brandTextSize: TextSizes.medium,
            ),
          ],
        )
      ],
    );
  }
}
