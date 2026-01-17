import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/common/widgets/loaders/animation_loader.dart';
import 'package:easyriz/common/widgets/loaders/loader_animation.dart';
import 'package:easyriz/features/media/controllers/media_controller.dart';
import 'package:easyriz/features/media/models/image_model.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/media_folder_drop_down.dart';
import 'package:easyriz/features/media/presentation/screens/media/widgets/view_image_details.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class MediaContent extends StatelessWidget {
  MediaContent(
      {super.key,
      required this.allowSelection,
      required this.allowMultipleSelection,
      this.alreadySelectedUrls,
      this.onImagesSelected});

  final bool allowSelection;
  final bool allowMultipleSelection;
  final List<String>? alreadySelectedUrls;
  final List<ImageModel> selectedImages = [];
  final Function(List<ImageModel> selectedImages)? onImagesSelected;

  @override
  Widget build(BuildContext context) {
    bool loadedPreviousSelection = false;
    final controller = MediaController.instance;
    return EasyRoundedContainer(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(AppLocalizations.of(context)!.nMedia('selectFolder'),
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(width: EasyRSizes.spaceBtwItems),
                MediaFolderDropDown(onChanged: (MediaCategory? newValue) {
                  if (newValue != null) {
                    controller.selectedPath.value = newValue;
                    controller.getMediaImages();
                  }
                }),
              ],
            ),
            //if(allowSelection && !EasyRDeviceUtils.isMobileScreen(context)) buildAddSelectedImagesButton()
          ],
        ),
        const SizedBox(
          height: EasyRSizes.spaceBtwSections,
        ),
        Obx(
          () {
            List<ImageModel> images = _getSelectedFolderImages(controller);

            if (!loadedPreviousSelection) {
              if (alreadySelectedUrls != null &&
                  alreadySelectedUrls!.isNotEmpty) {
                final selectedUrlsSet = Set<String>.from(alreadySelectedUrls!);
                for (var image in images) {
                  image.isSelected.value = selectedUrlsSet.contains(image.url);
                  if (image.isSelected.value) {
                    selectedImages.add(image);
                  }
                }
              } else {
                for (var image in images) {
                  image.isSelected.value = false;
                }
              }
              loadedPreviousSelection = true;
            }

            //if(controller.loading.value && images.isEmpty) return const EasyRLoaderAnimation();

            if (images.isEmpty) return _buildEmptyAnimationWidget(context);
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.start,
                  spacing: EasyRSizes.spaceBtwItems / 2,
                  runSpacing: EasyRSizes.spaceBtwItems / 2,
                  children: images.map((image) {
                    return GestureDetector(
                        onTap: () => Get.dialog(ImagePopUp(image: image)),
                        child: SizedBox(
                          width: EasyRDeviceUtils.isMobileScreen(context)
                              ? 170
                              : 140,
                          height: EasyRDeviceUtils.isMobileScreen(context)
                              ? 200
                              : 180,
                          child: Column(
                            children: [
                              allowSelection
                                  ? _buildListWithCheckbox(image)
                                  : _buildSimpleList(image),
                              Expanded(
                                  child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: EasyRSizes.sm),
                                      child: Text(image.filename,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis)))
                            ],
                          ),
                        ));
                  }).toList(),

                  // children: List.generate(5, (i) {
                  //   return const EasyRoundedImage(
                  //     imageType: ImageType.asset,
                  //     width: 90,
                  //     height: 90,
                  //     padding: EasyRSizes.sm,
                  //     image: EasyRImages.darkAppLogo,
                  //     //memoryImage: element.localImageToDisplay,
                  //     backgroundColor: EasyRColors.primaryBackground,
                  //   );
                  // })
                ),
                if (!controller.loading.value)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: EasyRSizes.spaceBtwSections),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: EasyRSizes.buttonWidth,
                          child: ElevatedButton.icon(
                            onPressed: () => controller.loadMoreImages(),
                            label: Text('Load More'),
                            icon: Icon(Iconsax.arrow_down),
                          ),
                        )
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [if (allowSelection) buildAddSelectedImagesButton()],
        ),
      ],
    ));
  }

  List<ImageModel> _getSelectedFolderImages(MediaController controller) {
    List<ImageModel> images = [];
    if (controller.selectedPath.value == MediaCategory.banners) {
      images = controller.allBannerImages
          .where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.brands) {
      images = controller.allBrandImages
          .where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.products) {
      images = controller.allProductImages
          .where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.categories) {
      images = controller.allCategoryImages
          .where((image) => image.url.isNotEmpty)
          .toList();
    } else if (controller.selectedPath.value == MediaCategory.users) {
      images = controller.allUserImages
          .where((image) => image.url.isNotEmpty)
          .toList();
    }
    return images;
  }

  Widget _buildEmptyAnimationWidget(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: EasyRSizes.lg * 3),
        child: EasyRAnimationLoaderWidget(
          text: "Select your desired folder",
          animation: EasyRImages.packageAnimation,
          width: 300,
          height: 300,
          style: Theme.of(context).textTheme.titleLarge,
        ));
  }

  _buildSimpleList(ImageModel image) {
    return EasyRoundedImage(
      imageType: ImageType.network,
      image: image.url,
      width: 140, //EasyRDeviceUtils.isMobileScreen(Get.context!) ? 180 : 140,
      height: 140,
      margin: EasyRSizes.spaceBtwItems / 2,
      backgroundColor: EasyRColors.primaryBackground,
    );
  }

  _buildListWithCheckbox(ImageModel image) {
    return Stack(children: [
      EasyRoundedImage(
        imageType: ImageType.network,
        image: image.url,
        width: 140,
        height: 140,
        margin: EasyRSizes.spaceBtwItems / 2,
        backgroundColor: EasyRColors.primaryBackground,
      ),
      Positioned(
        top: EasyRSizes.md,
        right: EasyRSizes.md,
        child: Obx(() => Checkbox(
            value: image.isSelected.value,
            onChanged: (selected) {
              if (selected != null) {
                image.isSelected.value = selected;

                if (selected) {
                  if (!allowMultipleSelection) {
                    for (var others in selectedImages) {
                      if (others != image) {
                        others.isSelected.value = false;
                      }
                    }
                    selectedImages.clear();
                  }
                  selectedImages.add(image);
                } else {
                  selectedImages.remove(image);
                }
              }
            })),
      ),
    ]);
  }

  buildAddSelectedImagesButton() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
            width: 120,
            child: OutlinedButton.icon(
              onPressed: () => Get.back(),
              label: const Text('Close'),
              icon: const Icon(Iconsax.close_circle),
            )),
        const SizedBox(width: EasyRSizes.spaceBtwItems),
        SizedBox(
            width: 120,
            child: ElevatedButton.icon(
                onPressed: () => Get.back(result: selectedImages),
                icon: const Icon(Iconsax.add),
                label: const Text('Add')))
      ],
    );
  }
}
