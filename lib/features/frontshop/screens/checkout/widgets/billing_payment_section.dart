import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRBillingPaymentSection extends StatelessWidget {
  const EasyRBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        EasyRAreaSectionHeading(
          title: AppLocalizations.of(context)!.nFrontshop('paymentMethod'),
          buttonTitle: AppLocalizations.of(context)!.nFrontshop('change'),
          onPressed: () {},
        ),
        const SizedBox(
          height: EasyRSizes.spaceBtwItems / 2,
        ),
        Row(
          children: [
            EasyRoundedContainer(
              width: 60,
              height: 35,
              backgroundColor: dark ? EasyRColors.light : EasyRColors.white,
              padding: const EdgeInsets.all(EasyRSizes.sm),
              child: const Image(
                image: AssetImage(EasyRImages.paypal),
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
            Text(
              'PayPal',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ],
    );
  }
}
