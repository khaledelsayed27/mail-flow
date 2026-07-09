// app_theme_colors.dart

import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class AppThemeColors {
  final bool isDarkMode;

  AppThemeColors(this.isDarkMode);

  Color get backgroundColor =>
      isDarkMode ? MyColors.mynightbackgroundcolor : MyColors.myBlueBackGround;

  Color get cardColor => isDarkMode ? MyColors.mycardnightcolor : Colors.white;
  Color get backgroundColorcard =>
      isDarkMode ? MyColors.mynightbackgroundcolor : Colors.white;
  Color get borderColor =>
      isDarkMode ? const Color(0xFF2A2F3A) : const Color(0xFFE8EDF4);

  Color get sectionTextColor => MyColors.myGrey;

  Color get titleColor => isDarkMode ? Colors.white : const Color(0xFF172033);

  Color get subtitleColor => MyColors.myGrey;

  Color get chevronColor =>
      isDarkMode ? const Color(0xFF8E99AB) : const Color(0xFFBCC6D6);

  Color get tileTitleColor =>
      isDarkMode ? Colors.white : const Color(0xFF1E293F);
}
