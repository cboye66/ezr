import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/features/shop/controllers/product/edit_product_controller.dart';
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
    final ProductImagesController imagesController = Get.put(ProductImagesController());
    final EditProductController editController = Get.put(EditProductController());
    return EasyRoundedContainer(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(AppLocalizations.of(context)!.nProducts('productThumbnail'),
          style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: EasyRSizes.spaceBtwItems),
      Obx(
        () {
          final hasError = editController.showThumbnailError.value &&
              (imagesController.selectedThumbnailImageUrl.value == null ||
               imagesController.selectedThumbnailImageUrl.value!.isEmpty);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EasyRoundedContainer(
                height: 300,
                backgroundColor: hasError
                    ? Theme.of(context).colorScheme.error.withValues(alpha: 0.08)
                    : EasyRColors.primaryBackground,
                child: Container(
                  decoration: hasError
                      ? BoxDecoration(
                          border: Border.all(color: Theme.of(context).colorScheme.error, width: 1.5),
                          borderRadius: BorderRadius.circular(EasyRSizes.borderRadiusLg),
                        )
                      : null,
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: EasyRoundedImage(
                                imageType: imagesController.selectedThumbnailImageUrl.value == null
                                    ? ImageType.asset
                                    : ImageType.network,
                                image: imagesController.selectedThumbnailImageUrl.value ??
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
                              onPressed: () {
                                imagesController.selectThumbnailImage();
                                editController.showThumbnailError.value = false;
                              },
                              child: Text(AppLocalizations.of(context)!.nProducts('updateThumbnail'))),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 6, left: 12),
                  child: Text(
                    AppLocalizations.of(context)!.nProducts('selectThumbnail'),
                    style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12),
                  ),
                ),
            ],
          );
        },
      )
    ]));
  }
}
