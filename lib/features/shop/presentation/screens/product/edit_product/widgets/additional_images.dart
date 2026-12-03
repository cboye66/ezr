import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/image_uploader.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:iconsax/iconsax.dart';

class ProductAdditionalImages extends StatelessWidget {
  const ProductAdditionalImages({super.key, required this.additionalProductImageUrls, this.onTapToAddImages, this.onTapToRemoveImage});

  final RxList<String> additionalProductImageUrls;
  final void Function()? onTapToAddImages;
  final void Function(int index)? onTapToRemoveImage;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: 300,
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: onTapToAddImages,
                child: EasyRoundedContainer(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(EasyRImages.defaultMultiImageIcon, width: 50, height: 50),
                        const Text('Add Additional Product Images')
                      ],
                    )
                  )
                )
              )
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    flex: 2, 
                    child: SizedBox(
                      height: 80,
                      child: _uploadedImagesOrEmptyList()
                    ),
                  ),
                  const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
                  EasyRoundedContainer(
                    width: 80,
                    height: 80,
                    showBorder: true,
                    borderColor: EasyRColors.grey,
                    backgroundColor: EasyRColors.white,
                    onTap: onTapToAddImages,
                    child: const Center(child: Icon(Iconsax.add)),
                  ),
                ],
              ),
            ),
          ],
        )
      )
    );
  }
  
  Widget? _uploadedImagesOrEmptyList() {
    return additionalProductImageUrls.isNotEmpty ? _uploadedImages() : emptyList();
  }
  
  Widget emptyList() {
    return ListView.separated(
      itemBuilder: (context, index) => const EasyRoundedContainer(
        backgroundColor: EasyRColors.primaryBackground,
        width: 80,
        height: 80,
      ), 
      separatorBuilder: (context, index) => const SizedBox(height: EasyRSizes.spaceBtwItems / 2), 
      itemCount: 6
    );
  }
  
  ListView _uploadedImages() {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) {
        final image = additionalProductImageUrls[index];
        return EasyRImageUploader (
          top: 0,
          right: 0,
          width: 80,
          height: 80,
          left: null,
          bottom: null,
          image: image,
          icon: Iconsax.trash,
          imageType: ImageType.network,
          onIconButtonPressed: () => onTapToRemoveImage!(index),
        );
      }, 
      separatorBuilder: (context, index) => const SizedBox(height: EasyRSizes.spaceBtwItems / 2), 
      itemCount: additionalProductImageUrls.length
    );
  }
}