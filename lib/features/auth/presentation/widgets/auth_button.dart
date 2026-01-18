import 'package:easyriz/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:easyriz/common/theme/color_palette.dart';

class AuthButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  const AuthButton({super.key, required this.buttonText, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
          ColorPalette.gradient1,
          ColorPalette.gradient2,
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight
        ),
        borderRadius: BorderRadius.circular(10)
      ),
      child: ElevatedButton(
        onPressed: onPressed, 
        style: ElevatedButton.styleFrom(
          fixedSize: const Size(150, 60),
          backgroundColor: EasyRColors.primary,
          shadowColor: ColorPalette.transparentColor,
          //minimumSize: const Size.fromHeight(50),
          //surfaceTintColor: const Color.fromARGB(14, 200, 200, 78)
        ),
        child: Text(buttonText,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800
          ),
        ),
      ),
    );
  }
}