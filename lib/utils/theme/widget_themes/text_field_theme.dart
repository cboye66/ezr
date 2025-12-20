import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class EasyRTextFormFieldTheme {
  EasyRTextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: EasyRColors.darkGrey,
    suffixIconColor: EasyRColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: EasyRSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: EasyRSizes.fontSizeMd, color: EasyRColors.textPrimary, fontFamily: 'Urbanist'),
    hintStyle: const TextStyle().copyWith(fontSize: EasyRSizes.fontSizeSm, color: EasyRColors.textSecondary, fontFamily: 'Urbanist'),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal, fontFamily: 'Urbanist'),
    floatingLabelStyle: const TextStyle().copyWith(color: EasyRColors.textSecondary, fontFamily: 'Urbanist'),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.borderPrimary),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.borderPrimary),
    ),
    focusedBorder:const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.borderSecondary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: EasyRColors.error),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: EasyRColors.darkGrey,
    suffixIconColor: EasyRColors.darkGrey,
    // constraints: const BoxConstraints.expand(height: EasyRSizes.inputFieldHeight),
    labelStyle: const TextStyle().copyWith(fontSize: EasyRSizes.fontSizeMd, color: EasyRColors.white, fontFamily: 'Urbanist'),
    hintStyle: const TextStyle().copyWith(fontSize: EasyRSizes.fontSizeSm, color: EasyRColors.white, fontFamily: 'Urbanist'),
    floatingLabelStyle: const TextStyle().copyWith(color: EasyRColors.white.withValues( alpha: 0.8), fontFamily: 'Urbanist'),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.darkGrey),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.darkGrey),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.white),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 1, color: EasyRColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(EasyRSizes.inputFieldRadius),
      borderSide: const BorderSide(width: 2, color: EasyRColors.error),
    ),
  );
}
