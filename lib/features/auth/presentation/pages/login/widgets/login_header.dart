import 'package:easyriz/features/auth/presentation/pages/login/widgets/policy_content.dart';
import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class EasyRLoginHeader extends StatelessWidget {
  const EasyRLoginHeader({
    super.key, required this.title, required this.subTitle,
  });
  final String title;
  final String subTitle;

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
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: EasyRSizes.sm),
          Text(subTitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
