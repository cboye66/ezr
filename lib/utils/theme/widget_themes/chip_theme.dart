import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class EasyRChipTheme {
  EasyRChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    checkmarkColor: EasyRColors.white,
    selectedColor: EasyRColors.primary,
    disabledColor: EasyRColors.grey.withValues( alpha: 0.4),
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle: const TextStyle(color: EasyRColors.black, fontFamily: 'Urbanist'),
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    checkmarkColor: EasyRColors.white,
    selectedColor: EasyRColors.primary,
    disabledColor: EasyRColors.darkerGrey,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    labelStyle: TextStyle(color: EasyRColors.white, fontFamily: 'Urbanist'),
  );
}
