import 'package:easyriz/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

/// A circular loader widget with customizable foreground and background colors.
class EasyRLoaderAnimation extends StatelessWidget {
  const EasyRLoaderAnimation({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //return Center(child: Lottie.asset(EasyRImages.defaultLoaderAnimation, height: 200, width: 200));
    return Center(child: Lottie.asset(EasyRImages.loadingJuggleAnimation, height: 200, width: 200));
  }
}