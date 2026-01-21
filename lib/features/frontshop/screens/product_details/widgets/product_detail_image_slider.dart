import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/icons/t_circular_icon.dart';
import '../../../../../common/widgets/images/t_rounded_image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRProductImageSlider extends StatelessWidget {
  const EasyRProductImageSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return EasyRCurvedEdgesWidget(
      child: Container(
        color: dark ? EasyRColors.darkGrey : EasyRColors.light,
        padding: const EdgeInsets.only(bottom: 0),
    
        /// -- If [size.isFinite': is not true.in Stack] error occurred -> Read README.md file at [DESIGN ERRORS] # 1
        child: Stack(
          children: [
            const SizedBox(
              height: 400,
              child: Padding(
                padding:
                    EdgeInsets.all(EasyRSizes.productImageRadius * 2),
                child: Center(
                    child: Image(
                        image: AssetImage(EasyRImages.productImage1))),
              ),
            ),
    
            /// slider
            Positioned(
              right: 0,
              bottom: 30,
              left: EasyRSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  itemCount: 6,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  separatorBuilder: (_, __) =>
                      const SizedBox(width: EasyRSizes.spaceBtwItems),
                  
                  itemBuilder: (_, index) => EasyRoundedImage(
                    width: 80,
                    backgroundColor:
                        dark ? EasyRColors.dark : EasyRColors.white,
                    border: Border.all(color: EasyRColors.primary),
                    padding: EasyRSizes.sm,
                    image: EasyRImages.productImage1,
                    imageType: ImageType.asset,
                  ),
                ),
              ),
            ),
    
            const EasyRAppBar(
              showBackArrow: true,
              actions: [
                EasyRCircularIcon(icon: Iconsax.heart5, color: Colors.red)
              ],
            )
          ],
        ),
      ),
    );
  }
}
