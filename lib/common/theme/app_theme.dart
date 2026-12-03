import 'package:flutter/material.dart';
import 'package:easyriz/common/theme/color_palette.dart';

class AppTheme {
  static OutlineInputBorder _border([Color color = ColorPalette.borderColor]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(
      color: color,
      width: 3
    )
  );
  static final blueTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color.fromARGB(255, 62, 64, 180),
    hintColor: const Color.fromARGB(255, 2, 6, 31),
    colorSchemeSeed: const Color(0xff6750a4), 
    useMaterial3: true,
    appBarTheme: const AppBarTheme(backgroundColor: Color.fromARGB(255, 35, 64, 98),
      titleTextStyle: TextStyle (fontSize: 26, fontStyle: FontStyle.normal, fontWeight: FontWeight.bold)
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle( fontSize: 24, fontStyle: FontStyle.normal)
    ),
  );

  static final darkTheme = ThemeData.dark();
  static final darkThemeV2 = ThemeData.dark().copyWith(
    appBarTheme: const AppBarTheme( backgroundColor: Color.fromARGB(255, 29, 30, 96),),
    scaffoldBackgroundColor: const Color.fromARGB(255, 29, 30, 96),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(13),
      enabledBorder: _border(),
      focusedBorder: _border(ColorPalette.borderColorBlue)
    )
  );

  static final lightTheme = ThemeData.light();
  static final lightThemeV2 = ThemeData.light().copyWith(
    scaffoldBackgroundColor: ColorPalette.backgroundColor
  );
}