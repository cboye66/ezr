import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/constants/text_strings.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class EasyRLoginHeader extends StatelessWidget {
  const EasyRLoginHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: EasyRDeviceUtils.isMobileScreen(context) ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          SizedBox(height: EasyRDeviceUtils.isMobileScreen(context) ? EasyRSizes.xl * 2 : 0 ),
          const Image(image: AssetImage(EasyRImages.whiteAppLogo), width: 100, height: 100),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Text(EasyRTexts.loginTitle, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: EasyRSizes.sm),
          Text(EasyRTexts.loginSubTitle, style: Theme.of(context).textTheme.bodyMedium),
    
        ],
      ),
    );
  }
}
