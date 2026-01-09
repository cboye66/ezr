import 'package:easyriz/l10n/app_localizations.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRTableHeader extends StatelessWidget {
  const EasyRTableHeader({super.key, this.onPressed, this.buttonText = 'Add', this.searchTextController, this.searchOnChanged, this.showLeftWidget = true});

  final Function()? onPressed;
  final String buttonText;
  
  final TextEditingController? searchTextController;
  final Function(String)? searchOnChanged;
  final bool showLeftWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          flex: EasyRDeviceUtils.isDesktopScreen(context) ? 3 : 1,
          child: 
          showLeftWidget ? Row(
            children: [
              SizedBox(
                width: 140,
                child: ElevatedButton(onPressed: onPressed, style: ElevatedButton.styleFrom(backgroundColor: EasyRColors.buttonPrimary), child: Text(buttonText)),
              )
            ],
          ): const SizedBox.shrink(),
        ),

        Expanded(
          flex: EasyRDeviceUtils.isDesktopScreen(context) ? 2 : EasyRDeviceUtils.isMobileScreen(context) ? 1 : 2,
          child: TextFormField(
            controller: searchTextController,
            onChanged: searchOnChanged,
            decoration: InputDecoration(hintText: '${AppLocalizations.of(context)!.searchHere} ...', prefixIcon: Icon(Iconsax.search_normal)),
          ) 
        )
      ],
    );
  }
}