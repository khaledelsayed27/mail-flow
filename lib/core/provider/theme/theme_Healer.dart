// theme_extension.dart

import 'package:flutter/material.dart';
import 'package:mail_flow/core/provider/theme/theme_Colors.dart';
import 'package:mail_flow/core/provider/theme/theme_provider.dart';
import 'package:provider/provider.dart';

extension ThemeHelper on BuildContext {
  AppThemeColors get appColors {
    final isDarkMode = watch<ThemeProvider>().isDarkMode;
    return AppThemeColors(isDarkMode);
  }
}
