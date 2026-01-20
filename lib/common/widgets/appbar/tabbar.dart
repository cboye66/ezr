import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/device/device_utility.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRTabBar extends StatelessWidget implements PreferredSizeWidget{
  const EasyRTabBar({super.key, required this.tabs});

  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = EasyRHelperFunctions.isDarkMode(context);

    return Material(
      color: dark ? EasyRColors.black : EasyRColors.white,
      child: TabBar(
        tabs: tabs,
        isScrollable: true,
        indicatorColor: EasyRColors.primary,
        labelColor: dark? EasyRColors.white : EasyRColors.primary,
        unselectedLabelColor: EasyRColors.darkGrey,
      ),
    );
  }

  @override 
  Size get preferredSize => Size.fromHeight(EasyRDeviceUtils.getAppBarHeight());
}