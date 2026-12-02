import 'package:flutter/material.dart';

import '../constants/colors.dart';
import 'widget_themes/appbar_theme.dart';
import 'widget_themes/bottom_sheet_theme.dart';
import 'widget_themes/checkbox_theme.dart';
import 'widget_themes/chip_theme.dart';
import 'widget_themes/elevated_button_theme.dart';
import 'widget_themes/outlined_button_theme.dart';
import 'widget_themes/text_field_theme.dart';
import 'widget_themes/text_theme.dart';

class EasyRAppTheme {
  EasyRAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Urbanist',
    disabledColor: EasyRColors.grey,
    brightness: Brightness.light,
    primaryColor: EasyRColors.primary,
    textTheme: EasyRTextTheme.lightTextTheme,
    chipTheme: EasyRChipTheme.lightChipTheme,
    appBarTheme: EasyRAppBarTheme.lightAppBarTheme,
    checkboxTheme: EasyRCheckboxTheme.lightCheckboxTheme,
    scaffoldBackgroundColor: EasyRColors.primaryBackground,
    bottomSheetTheme: EasyRBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: EasyRElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: EasyROutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: EasyRTextFormFieldTheme.lightInputDecorationTheme,
    scrollbarTheme: const ScrollbarThemeData(
      thumbVisibility: WidgetStatePropertyAll(true),
      thickness: WidgetStatePropertyAll(6),
      radius: Radius.circular(3),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Urbanist',
    disabledColor: EasyRColors.grey,
    brightness: Brightness.dark,
    primaryColor: EasyRColors.primary,
    textTheme: EasyRTextTheme.darkTextTheme,
    chipTheme: EasyRChipTheme.darkChipTheme,
    appBarTheme: EasyRAppBarTheme.darkAppBarTheme,
    checkboxTheme: EasyRCheckboxTheme.darkCheckboxTheme,
    scaffoldBackgroundColor: EasyRColors.primary.withValues( alpha: 0.1),
    bottomSheetTheme: EasyRBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: EasyRElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: EasyROutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: EasyRTextFormFieldTheme.darkInputDecorationTheme,
    scrollbarTheme: const ScrollbarThemeData(
      thumbVisibility: WidgetStatePropertyAll(true),
      thickness: WidgetStatePropertyAll(6),
      radius: Radius.circular(3),
    ),
  );
}
