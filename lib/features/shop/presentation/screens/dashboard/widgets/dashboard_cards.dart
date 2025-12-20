import 'package:easyriz/common/widgets/containers/rounded_container.dart';
import 'package:easyriz/common/widgets/texts/section_heading.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRCard extends StatelessWidget {
  const EasyRCard({
    super.key,
    required this.title,
    required this.subTitle,
    required this.stats, 
    this.icon = Iconsax.arrow_up_3,
    this.color = EasyRColors.success,
    this.onTap,
  });
  final String title;
  final String subTitle;
  final String stats;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return EasyRoundedContainer(
      onTap: onTap,
      padding: const EdgeInsets.all(EasyRSizes.lg),
      child: Column (
        children: [
        EasyRSectionHeading(title: title, textColor: EasyRColors.textSecondary),
        const SizedBox(height: EasyRSizes.spaceBtwSections),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(subTitle, style: Theme.of(context).textTheme.headlineMedium),
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row (
                    children: [
                      Icon(icon, color: color, size: EasyRSizes.iconSm),
                      SizedBox(width: EasyRSizes.sm),
                      Text('$stats%', style: Theme.of(context).textTheme.titleLarge!.apply(color: EasyRColors.success, overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                  SizedBox(
                    width: 100,
                    child: Text('Since last month', style: Theme.of(context).textTheme.labelMedium, overflow: TextOverflow.ellipsis)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}