import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRVerticalImageText extends StatelessWidget {
  const EasyRVerticalImageText({
    super.key, required this.image, required this.title, this.textColor, this.backgroundColor, this.onTap,
  });

  final String image, title;
  final Color? textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: EasyRSizes.spaceBtwItems / 2),
        child: Column(
          children: [
            Container(
              width: 71,
              height: 71,
              padding: const EdgeInsets.all(EasyRSizes.sm),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: backgroundColor ?? (dark ? EasyRColors.black : EasyRColors.white)
              ),
              child: Center(
                child: Image(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                  color: EasyRColors.dark
                ),
              ),
            ),
            const SizedBox(height: EasyRSizes.spaceBtwItems / 2,),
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
