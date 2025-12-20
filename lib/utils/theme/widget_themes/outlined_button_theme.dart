import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

/* -- Light & Dark Outlined Button Themes -- */
class EasyROutlinedButtonTheme {
  EasyROutlinedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightOutlinedButtonTheme  = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: EasyRColors.dark,
      side: const BorderSide(color: EasyRColors.borderPrimary),
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius)),
      textStyle: const TextStyle(fontSize: 16, color: EasyRColors.black, fontWeight: FontWeight.w600, fontFamily: 'Urbanist'),
    ),
  );

  /* -- Dark Theme -- */
  static final darkOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: EasyRColors.light,
      side: const BorderSide(color: EasyRColors.borderPrimary),
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight, horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius)),
      textStyle: const TextStyle(fontSize: 16, color: EasyRColors.textWhite, fontWeight: FontWeight.w600, fontFamily: 'Urbanist'),
    ),
  );
}
