import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRAppBarTheme{
  EasyRAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    iconTheme: IconThemeData(color: EasyRColors.iconPrimary, size: EasyRSizes.iconMd),
    actionsIconTheme: IconThemeData(color: EasyRColors.iconPrimary, size: EasyRSizes.iconMd),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: EasyRColors.black, fontFamily: 'Urbanist'),
  );
  static const darkAppBarTheme = AppBarTheme(
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    backgroundColor: EasyRColors.dark,
    surfaceTintColor: EasyRColors.dark,
    iconTheme: IconThemeData(color: EasyRColors.black, size: EasyRSizes.iconMd),
    actionsIconTheme: IconThemeData(color: EasyRColors.white, size: EasyRSizes.iconMd),
    titleTextStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600, color: EasyRColors.white, fontFamily: 'Urbanist'),
  );
}