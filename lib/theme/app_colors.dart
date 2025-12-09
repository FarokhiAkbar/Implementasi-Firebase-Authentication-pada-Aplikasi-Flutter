// lib/theme/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors - Warna Utama Aplikasi
  static const Color primary = Color(0xFF3D5AFE);
  static const Color primaryLight = Color(0xFF6E7CFF);
  static const Color primaryDark = Color(0xFF0031CA);
  
  // Secondary Colors - Warna Sekunder
  static const Color secondary = Color(0xFF536DFE);
  static const Color secondaryLight = Color(0xFF849BFF);
  static const Color secondaryDark = Color(0xFF1E43CB);
  
  // Background Colors
  static const Color background = Color(0xFFF5F6FA);
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFFE5E7EB);
  
  // Basic Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;
  
  // Grey Scale
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyLight = Color(0xFFE0E0E0);
  static const Color greyDark = Color(0xFF616161);
  static const Color greyExtraLight = Color(0xFFF5F5F5);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  static const Color textDisabled = Color(0xFF9E9E9E);
  
  // Status Colors
  static const Color error = Color(0xFFD32F2F);
  static const Color errorLight = Color(0xFFEF5350);
  static const Color errorDark = Color(0xFFC62828);
  
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFF81C784);
  static const Color successDark = Color(0xFF388E3C);
  
  static const Color warning = Color(0xFFFFA726);
  static const Color warningLight = Color(0xFFFFB74D);
  static const Color warningDark = Color(0xFFF57C00);
  
  static const Color info = Color(0xFF29B6F6);
  static const Color infoLight = Color(0xFF4FC3F7);
  static const Color infoDark = Color(0xFF0288D1);
  
  // Border Colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color borderLight = Color(0xFFEEEEEE);
  static const Color borderDark = Color(0xFFBDBDBD);
  
  // Divider Color
  static const Color divider = Color(0xFFE0E0E0);
  
  // Shadow Colors
  static Color shadowLight = Colors.black.withOpacity(0.05);
  static Color shadowMedium = Colors.black.withOpacity(0.1);
  static Color shadowDark = Colors.black.withOpacity(0.2);
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      secondary,
    ],
  );
  
  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      success,
      successDark,
    ],
  );
  
  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      error,
      errorDark,
    ],
  );
  
  // Overlay Colors
  static Color overlay = Colors.black.withOpacity(0.5);
  static Color overlayLight = Colors.black.withOpacity(0.3);
  static Color overlayDark = Colors.black.withOpacity(0.7);
  
  // Shimmer Colors (untuk loading skeleton)
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  
  // Social Media Colors (jika diperlukan)
  static const Color facebook = Color(0xFF1877F2);
  static const Color google = Color(0xFFDB4437);
  static const Color apple = Color(0xFF000000);
  static const Color twitter = Color(0xFF1DA1F2);
  static const Color instagram = Color(0xFFE4405F);
  
  // Material Color untuk ThemeData
  static const MaterialColor primarySwatch = MaterialColor(
    0xFF3D5AFE,
    <int, Color>{
      50: Color(0xFFE8EAFF),
      100: Color(0xFFC5CAFF),
      200: Color(0xFF9FA8FF),
      300: Color(0xFF7886FF),
      400: Color(0xFF5B6CFF),
      500: Color(0xFF3D5AFE),
      600: Color(0xFF3752FE),
      700: Color(0xFF2F48FE),
      800: Color(0xFF273FFE),
      900: Color(0xFF1A2EFD),
    },
  );
  
  // Method untuk mendapatkan warna berdasarkan brightness
  static Color getColorByBrightness(Color lightColor, Color darkColor, BuildContext context) {
    return Theme.of(context).brightness == Brightness.light ? lightColor : darkColor;
  }
  
  // Method untuk mendapatkan opacity dari warna
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
  
  // Method untuk lighten color
  static Color lighten(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslLight = hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));
    return hslLight.toColor();
  }
  
  // Method untuk darken color
  static Color darken(Color color, [double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(color);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}