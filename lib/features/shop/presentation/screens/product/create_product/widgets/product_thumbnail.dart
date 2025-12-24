import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_rounded_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductThumbnailImage extends StatelessWidget {
  const ProductThumbnailImage({super.key});

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      child: Column (
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Product Thumbnail', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: EasyRSizes.spaceBtwItems),

          EasyRoundedContainer(
            height: 300,
            backgroundColor: EasyRColors.primaryBackground,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded (
                        child: EasyRoundedImage(
                          imageType: ImageType.asset,
                          image: EasyRImages.defaultSingleImageIcon,
                          width: 210,
                          height: 210,
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: 190, 
                    child: OutlinedButton(
                      onPressed: (){}, 
                      child: const Text('Add Thumbnail')
                    ),
                  ),
                ],
              ),
            ),
          )
        ]
      )
    );
  }
}