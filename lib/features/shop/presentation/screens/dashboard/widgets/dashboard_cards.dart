import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/icons/t_circular_icon.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRCard extends StatelessWidget {
  const EasyRCard({
    super.key,
    required this.title,
    required this.subTitle,
    this.stats,
    this.icon = Iconsax.arrow_up_3,
    this.color = EasyRColors.success,
    this.onTap,
  });
  final String title;
  final String subTitle;
  final double? stats;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap; 
  //final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(EasyRSizes.lg),
      child: Column(
        children: [
          EasyRSectionHeading(
                  title: title, textColor: EasyRColors.textSecondary),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  subTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: EasyRSizes.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (stats != null)
                    Row(
                      children: [
                        Icon(icon, color: color, size: EasyRSizes.iconSm),
                        const SizedBox(width: EasyRSizes.xs),
                        Text('${stats!.toStringAsFixed(1)}%',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge!
                                .apply(
                                    color: color,
                                    overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  const SizedBox(height: EasyRSizes.xs),
                  SizedBox(
                      width: 135,
                      child: Text(
                        AppLocalizations.of(context)!
                            .nDashboard('sinceLastMonth'),
                        style: Theme.of(context).textTheme.labelMedium,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                      )),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class EasyRCard2 extends StatelessWidget {
  const EasyRCard2({
    super.key,
    required this.title,
    required this.subTitle,
    this.stats,
    this.icon = Iconsax.arrow_up_3,
    this.color = EasyRColors.success,
    this.onTap, required this.headingIcon, required this.headingIconColor, required this.headingIconBgColor,
  });
  final String title;
  final String subTitle;
  final double? stats;
  final IconData icon, headingIcon;
  final Color color, headingIconColor, headingIconBgColor;
  final VoidCallback? onTap; 
  //final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(EasyRSizes.lg),
      child: Column(
        children: [
          Row(
            children: [
              EasyRCircularIcon(
                icon: headingIcon,
                backgroundColor: headingIconBgColor,
                color: headingIconColor,
                size: EasyRSizes.md,
              ),
              const SizedBox(width: EasyRSizes.spaceBtwItems),
              EasyRSectionHeading(
                  title: title, textColor: EasyRColors.textSecondary),
            ],
          ),
          const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  subTitle,
                  style: Theme.of(context).textTheme.headlineMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: EasyRSizes.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (stats != null)
                    Row(
                      children: [
                        Icon(icon, color: color, size: EasyRSizes.iconSm),
                        const SizedBox(width: EasyRSizes.xs),
                        Text('${stats!.toStringAsFixed(1)}%',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge!
                                .apply(
                                    color: color,
                                    overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  const SizedBox(height: EasyRSizes.xs),
                  SizedBox(
                      width: 135,
                      child: Text(
                        AppLocalizations.of(context)!
                            .nDashboard('sinceLastMonth'),
                        style: Theme.of(context).textTheme.labelMedium,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                      )),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
