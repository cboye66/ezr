import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/common/widgets/texts/brand_title_text_verified_icon.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRBrandCard extends StatelessWidget {
  const EasyRBrandCard({
    super.key, this.showBorder = true, this.onTap
  });

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: EasyRoundedContainer(
        padding: const EdgeInsets.all(EasyRSizes.sm),
        showBorder: showBorder,
        backgroundColor: Colors.transparent,
        child: Row(
          children: [
            Flexible(
              child: EasyRCircularImage(
                image: EasyRImages.productImage1,
                backgroundColor: Colors.transparent,
                overlayColor: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.white : EasyRColors.black,
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
            
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //Text('Nike', style: Theme.of(context).textTheme.titleLarge,), 
                  const EasyRBrandTitleWithVerifiedIcon(title: 'Nike', brandTextSize: TextSizes.large),
                  Text(
                    '256 products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  )                              
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}