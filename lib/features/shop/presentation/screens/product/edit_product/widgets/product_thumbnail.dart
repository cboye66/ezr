import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/product/product_images_controller.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductThumbnailImage extends StatelessWidget {
  const ProductThumbnailImage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductImagesController controller =
        Get.put(ProductImagesController());
    return EasyRoundedContainer(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(AppLocalizations.of(context)!.nProducts('productThumbnail'),
          style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: EasyRSizes.spaceBtwItems),
      Obx(
        () => EasyRoundedContainer(
          height: 300,
          backgroundColor: EasyRColors.primaryBackground,
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: EasyRoundedImage(
                        imageType:
                            controller.selectedThumbnailImageUrl.value == null
                                ? ImageType.asset
                                : ImageType.network,
                        image: controller.selectedThumbnailImageUrl.value ??
                            EasyRImages.defaultSingleImageIcon,
                        width: 210,
                        height: 210,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  width: 190,
                  child: OutlinedButton(
                      onPressed: () => controller.selectThumbnailImage(),
                      child: Text(AppLocalizations.of(context)!
                          .nProducts('updateThumbnail'))),
                ),
              ],
            ),
          ),
        ),
      )
    ]));
  }
}
