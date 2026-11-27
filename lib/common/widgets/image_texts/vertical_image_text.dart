import 'package:easyriz/common/widgets/images/t_circular_image.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRVerticalImageText extends StatelessWidget {
  const EasyRVerticalImageText({
    super.key, required this.image, required this.title, this.textColor, this.backgroundColor, this.isNetworkImage = true, this.onTap,
  });

  final String image, title;
  final Color? textColor;
  final Color? backgroundColor;
  final bool isNetworkImage;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: EasyRSizes.spaceBtwItems / 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            EasyRCircularImage(
              image: image,
              fit: BoxFit.fitWidth,
              padding: EasyRSizes.sm * 1.4,
              imageType:  isNetworkImage ? ImageType.network : ImageType.asset,
              backgroundColor: backgroundColor,
              overlayColor: null, // EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.light : EasyRColors.dark,
            ),
            // Container(
            //   width: 71,
            //   height: 71,
            //   padding: const EdgeInsets.all(EasyRSizes.sm),
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(100),
            //     color: backgroundColor ?? (dark ? EasyRColors.black : EasyRColors.white)
            //   ),
            //   child: Center(
            //     child: Image(
            //       image: AssetImage(image),
            //       fit: BoxFit.cover,
            //       color: EasyRColors.dark
            //     ),
            //   ),
            // ),
            const SizedBox(height: EasyRSizes.spaceBtwItems / 4,),
            SizedBox(
              width: 70, 
              child: Text(
                title,
                style: Theme.of(context).textTheme.labelMedium!.apply(color: textColor ?? (dark ? EasyRColors.black : EasyRColors.white)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            
          ],
        ),
      ),
    );
  }
}
