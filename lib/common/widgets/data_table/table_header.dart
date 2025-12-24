import 'package:easyriz/utils/device/device_utility.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EasyRTableHeader extends StatelessWidget {
  const EasyRTableHeader({super.key, this.onPressed, required this.buttonText, this.searchTextController, this.searchOnChanged});

  final Function()? onPressed;
  final String buttonText;
  
  final TextEditingController? searchTextController;
  final Function(String)? searchOnChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          flex: EasyRDeviceUtils.isDesktopScreen(context) ? 3 : 1,
          child: Row(
            children: [
              SizedBox(
                width: kIsWeb ? 200 : 130,
                child: ElevatedButton(onPressed: onPressed, child: Text(buttonText)),
              )
            ],
          )  
        ),
        Expanded(
          flex: EasyRDeviceUtils.isDesktopScreen(context) ? 2 : 1,
          child: TextFormField(
            controller: searchTextController,
            onChanged: searchOnChanged,
            decoration: const InputDecoration(hintText: 'Search here ...', prefixIcon: Icon(Iconsax.search_normal)),
          ) 
        )
      ],
    );
  }
}