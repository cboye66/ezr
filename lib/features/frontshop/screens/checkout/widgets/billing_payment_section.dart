import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:easyriz/features/frontshop/controllers/checkout_controller.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRBillingPaymentSection extends StatelessWidget {
  const EasyRBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller =  CheckoutController.instance;
    final dark = EasyRHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EasyRAreaSectionHeading(
          title: AppLocalizations.of(context)!.nFrontshop('paymentMethod'),
          buttonTitle: AppLocalizations.of(context)!.nFrontshop('change'),
          onPressed: () => controller.selectPaymentMethod(context),
        ),
        const SizedBox(
          height: EasyRSizes.spaceBtwItems / 2,
        ),
        Obx(
          () => controller.selectedPaymentMethod.value.name != '' ? Row(
            
            children: [
              EasyRoundedContainer(
                width: 60,
                height: 35,
                backgroundColor: dark ? EasyRColors.light : EasyRColors.white,
                padding: const EdgeInsets.all(EasyRSizes.sm),
                child: Image(
                  image: AssetImage(controller.selectedPaymentMethod.value.image),
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems / 2),
              Text(
                controller.selectedPaymentMethod.value.name,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ) : Text('Select Payment method', style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
