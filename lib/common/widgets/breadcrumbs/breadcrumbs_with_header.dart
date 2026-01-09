import 'package:easyriz/common/widgets/texts/page_heading.dart';
import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/routes/base_routes.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class EasyRBreadcrumbsWithHeader extends StatelessWidget {
  const EasyRBreadcrumbsWithHeader({super.key, required this.heading, required this.breadcrumbItems, this.returnToPreviousScreen = false});

  final String heading;

  final List<String> breadcrumbItems;

  final bool returnToPreviousScreen;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if(returnToPreviousScreen) IconButton(onPressed: () => Get.back(), icon: const Icon(Iconsax.arrow_left)),
            returnToPreviousScreen ? const SizedBox(width: EasyRSizes.spaceBtwItems) : const SizedBox(width: 0),
            EasyRPageHeading(heading: heading),
          ],
        ),        
        const SizedBox(height: EasyRSizes.sm),
        Row(
          children: [
            InkWell(
              onTap:() => Get.offAllNamed(BaseRoutes.dashboard),
              child: Padding(
                padding: const EdgeInsets.all(EasyRSizes.xs),
                child: Text('Dashboard', style: Theme.of(context).textTheme.bodySmall!.apply(fontWeightDelta: -1)),
              ),
            ),

            for(int i = 0; i < breadcrumbItems.length; i++)
              Row(
                children: [

                  const Text("/"), //separator
                  InkWell(
                    onTap:() => i == breadcrumbItems.length - 1 ? null : Get.toNamed(breadcrumbItems[i]),
                    child: Padding(
                      padding: const EdgeInsets.all(EasyRSizes.xs),
                      child: Text(i == breadcrumbItems.length - 1 ? AppLocalizations.of(context)!.nSideBarItems(breadcrumbItems[i]).capitalize.toString() : capitalize(AppLocalizations.of(context)!.nSideBarItems(breadcrumbItems[i].substring(1))), style: Theme.of(context).textTheme.bodySmall!.apply(fontWeightDelta: -1)),
                      //child: Text(i == breadcrumbItems.length - 1 ? breadcrumbItems[i].capitalize.toString() : capitalize(breadcrumbItems[i].substring(1)), style: Theme.of(context).textTheme.bodySmall!.apply(fontWeightDelta: -1)),
                    ),
                  ),
                ],
              )

          ],
        ),
      ],
    );
  }
  
  String capitalize(String s) {
    return s.isEmpty ? '' : s[0].toUpperCase() + s.substring(1);
  }
}