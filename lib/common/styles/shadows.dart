import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';


class EasyRShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: EasyRColors.darkGrey.withValues( alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2)
  );
  static final horizontalProductShadow = BoxShadow(
    color: EasyRColors.darkGrey.withValues( alpha: 0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2)
  );
}
