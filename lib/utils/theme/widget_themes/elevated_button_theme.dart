import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

/* -- Light & Dark Elevated Button Themes -- */
class EasyRElevatedButtonTheme {
  EasyRElevatedButtonTheme._(); //To avoid creating instances


  /* -- Light Theme -- */
  static final lightElevatedButtonTheme  = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: EasyRColors.light,
      backgroundColor: EasyRColors.primary,
      disabledForegroundColor: EasyRColors.darkGrey,
      disabledBackgroundColor: EasyRColors.buttonDisabled,
      side: const BorderSide(color: EasyRColors.primary),
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius)),
      textStyle: const TextStyle(fontSize: 16, color: EasyRColors.textWhite, fontWeight: FontWeight.w500, fontFamily: 'Urbanist'),
    ),
  );

  /* -- Dark Theme -- */
  static final darkElevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 0,
      foregroundColor: EasyRColors.light,
      backgroundColor: EasyRColors.primary,
      disabledForegroundColor: EasyRColors.darkGrey,
      disabledBackgroundColor: EasyRColors.darkerGrey,
      side: const BorderSide(color: EasyRColors.primary),
      padding: const EdgeInsets.symmetric(vertical: EasyRSizes.buttonHeight),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(EasyRSizes.buttonRadius)),
      textStyle: const TextStyle(fontSize: 16, color: EasyRColors.textWhite, fontWeight: FontWeight.w600, fontFamily: 'Urbanist'),
    ),
  );
}
