import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

class Styles {
  static ThemeData themeData({required bool isDarkTheme, required BuildContext context}){
    return ThemeData(
      scaffoldBackgroundColor: isDarkTheme ? AppColors.darkScaffoldColor : AppColors.lightScaffoldColor,
      iconTheme: IconThemeData(color: isDarkTheme ? Colors.white : Colors.black),
      textButtonTheme: TextButtonThemeData(style: ButtonStyle(iconColor: MaterialStateProperty.all(isDarkTheme ? Colors.white : Colors.black))),
      // cardColor: isDarkTheme ? const Color.fromARGB(255, 13, 6, 17) : AppColors.lightCardColor,
        cardTheme: CardTheme(shadowColor: isDarkTheme ? Colors.white : Colors.black, color: isDarkTheme ? AppColors.darkScaffoldColor : Colors.black),
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      appBarTheme: AppBarTheme(
        backgroundColor: isDarkTheme
            ? AppColors.darkScaffoldColor
            : AppColors.lightScaffoldColor,
        elevation: 0,
        iconTheme: IconThemeData(color: isDarkTheme ? Colors.white : Colors.black),
        titleTextStyle: TextStyle(color: isDarkTheme ? Colors.white : Colors.black)
      ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          contentPadding: const EdgeInsets.all(10),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              width: 1,
              color: Colors.transparent,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              color: isDarkTheme ? Colors.white : Colors.black,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              color: Theme.of(context).colorScheme.error,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              width: 1,
              color: Theme.of(context).colorScheme.error,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
        ));
  }
}