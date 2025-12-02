import 'package:easyriz/common/styles/spacing_styles.dart';
import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/sizes.dart';
import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

class EasyRLoginTemplate extends StatelessWidget {
  const EasyRLoginTemplate({super.key, required this.child});

  final Widget child;
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 550,
        child: SingleChildScrollView(
          child: Container(
            padding: EasyRSpacingStyle.paddingWithAppBarHeight,
            decoration: BoxDecoration(
              color: EasyRHelperFunctions.isDarkMode(context) ? EasyRColors.black : EasyRColors.white,
              borderRadius: BorderRadius.circular(EasyRSizes.cardRadiusLg),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}