import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/area_section_heading.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/l10n/app_localizations.dart';

import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class EasyRBillingAddressSection extends StatelessWidget {
  const EasyRBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EasyRAreaSectionHeading(
          title: AppLocalizations.of(context)!.nFrontshop('billingAddress'),
          buttonTitle: AppLocalizations.of(context)!.nFrontshop('change'),
          onPressed: () {
            // Hook up your address selection flow here.
          },
        ),
        const SizedBox(height: EasyRSizes.spaceBtwItems),
        EasyRoundedContainer(
          showBorder: true,
          backgroundColor: dark ? EasyRColors.dark : EasyRColors.light,
          padding: const EdgeInsets.all(EasyRSizes.md),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(EasyRSizes.sm),
                decoration: BoxDecoration(
                  color: dark
                      ? EasyRColors.primary.withAlpha(40)
                      : EasyRColors.primary.withAlpha(20),
                  borderRadius: BorderRadius.circular(EasyRSizes.sm),
                ),
                child:
                    const Icon(Icons.home_filled, color: EasyRColors.primary),
              ),
              const SizedBox(width: EasyRSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'John Doe',
                            style: Theme.of(context).textTheme.titleMedium,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: EasyRSizes.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: EasyRSizes.sm,
                            vertical: EasyRSizes.xs,
                          ),
                          decoration: BoxDecoration(
                            color: EasyRColors.primary.withAlpha(35),
                            borderRadius: BorderRadius.circular(EasyRSizes.sm),
                          ),
                          child: Text(
                            'Default',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                    color: EasyRColors.primary,
                                    fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: EasyRSizes.sm),
                    Row(
                      children: [
                        const Icon(Icons.phone, size: 16, color: Colors.grey),
                        const SizedBox(width: EasyRSizes.sm),
                        Text('+123 456 7890',
                            style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                    const SizedBox(height: EasyRSizes.sm),
                    Text(
                      '58 Sandpit Road, Buea Town',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: EasyRSizes.xs),
                    Text(
                      'South West, Cameroon',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
