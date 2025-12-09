// lib/theme/app_textstyle.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyle {
  // ============================================
  // HEADING STYLES
  // ============================================
  
  // Heading 1 - Untuk judul halaman utama (32px)
  static TextStyle heading1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -0.5,
    height: 1.2,
  );
  
  // Heading 2 - Untuk subjudul (24px)
  static TextStyle heading2 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -0.3,
    height: 1.3,
  );
  
  // Heading 3 - Untuk section title (20px)
  static TextStyle heading3 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: -0.2,
    height: 1.4,
  );
  
  // Heading 4 - Untuk card title (18px)
  static TextStyle heading4 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0,
    height: 1.4,
  );
  
  // Heading 5 - Untuk small title (16px)
  static TextStyle heading5 = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 0,
    height: 1.5,
  );
  
  // ============================================
  // BODY STYLES
  // ============================================
  
  // Body Large - Untuk body text utama (16px)
  static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    letterSpacing: 0.15,
    height: 1.5,
  );
  
  // Body Medium - Untuk body text standar (14px)
  static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    letterSpacing: 0.25,
    height: 1.5,
  );
  
  // Body Small - Untuk text kecil (12px)
  static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    letterSpacing: 0.4,
    height: 1.5,
  );
  
  // Caption - Untuk keterangan (11px)
  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    letterSpacing: 0.4,
    height: 1.3,
  );
  
  // ============================================
  // BUTTON STYLES
  // ============================================
  
  // Button Large - Untuk button utama (16px)
  static TextStyle button = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.5,
    height: 1.2,
  );
  
  // Button Medium - Untuk button standar (14px)
  static TextStyle buttonMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.5,
    height: 1.2,
  );
  
  // Button Small - Untuk button kecil (12px)
  static TextStyle buttonSmall = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.5,
    height: 1.2,
  );
  
  // ============================================
  // LABEL STYLES
  // ============================================
  
  // Label Large - Untuk label form (14px)
  static TextStyle labelLarge = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    letterSpacing: 0.1,
    height: 1.3,
  );
  
  // Label Medium - Untuk label standar (12px)
  static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
    height: 1.3,
  );
  
  // Label Small - Untuk label kecil (10px)
  static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textHint,
    letterSpacing: 0.5,
    height: 1.3,
  );
  
  // ============================================
  // SPECIAL STYLES
  // ============================================
  
  // Overline - Untuk text uppercase kecil
  static TextStyle overline = GoogleFonts.poppins(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 1.5,
    height: 1.3,
  );
  
  // Link - Untuk hyperlink
  static TextStyle link = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.primary,
    letterSpacing: 0.25,
    height: 1.5,
    decoration: TextDecoration.underline,
  );
  
  // Error - Untuk pesan error
  static TextStyle error = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.error,
    letterSpacing: 0.4,
    height: 1.3,
  );
  
  // Success - Untuk pesan success
  static TextStyle success = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.success,
    letterSpacing: 0.4,
    height: 1.3,
  );
  
  // ============================================
  // HELPER METHODS
  // ============================================
  
  // Method untuk membuat text style dengan warna custom
  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }
  
  // Method untuk membuat text style dengan font weight custom
  static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
  }
  
  // Method untuk membuat text style dengan font size custom
  static TextStyle withSize(TextStyle style, double size) {
    return style.copyWith(fontSize: size);
  }
  
  // Method untuk membuat text style bold
  static TextStyle bold(TextStyle style) {
    return style.copyWith(fontWeight: FontWeight.bold);
  }
  
  // Method untuk membuat text style italic
  static TextStyle italic(TextStyle style) {
    return style.copyWith(fontStyle: FontStyle.italic);
  }
  
  // Method untuk membuat text style dengan underline
  static TextStyle underline(TextStyle style) {
    return style.copyWith(decoration: TextDecoration.underline);
  }
  
  // Method untuk membuat text style dengan line through
  static TextStyle lineThrough(TextStyle style) {
    return style.copyWith(decoration: TextDecoration.lineThrough);
  }
  
  // ============================================
  // PRESET COMBINATIONS
  // ============================================
  
  // Title dengan subtitle
  static TextStyle titlePrimary = heading2.copyWith(color: AppColors.primary);
  static TextStyle titleSecondary = heading3.copyWith(color: AppColors.secondary);
  
  // Body dengan variasi warna
  static TextStyle bodyPrimary = bodyMedium.copyWith(color: AppColors.textPrimary);
  static TextStyle bodySecondary = bodyMedium.copyWith(color: AppColors.textSecondary);
  static TextStyle bodyHint = bodyMedium.copyWith(color: AppColors.textHint);
  static TextStyle bodyDisabled = bodyMedium.copyWith(color: AppColors.textDisabled);
  
  // Button dengan variasi warna
  static TextStyle buttonPrimary = button.copyWith(color: AppColors.white);
  static TextStyle buttonSecondary = button.copyWith(color: AppColors.primary);
  static TextStyle buttonError = button.copyWith(color: AppColors.white);
  static TextStyle buttonSuccess = button.copyWith(color: AppColors.white);
  
  // Text untuk AppBar
  static TextStyle appBarTitle = heading3.copyWith(color: AppColors.white);
  
  // Text untuk TabBar
  static TextStyle tabSelected = labelLarge.copyWith(color: AppColors.primary);
  static TextStyle tabUnselected = labelLarge.copyWith(color: AppColors.textSecondary);
  
  // Text untuk List Item
  static TextStyle listTitle = bodyLarge.copyWith(fontWeight: FontWeight.w600);
  static TextStyle listSubtitle = bodySmall.copyWith(color: AppColors.textSecondary);
  
  // Text untuk Card
  static TextStyle cardTitle = heading4;
  static TextStyle cardSubtitle = bodyMedium.copyWith(color: AppColors.textSecondary);
  
  // Text untuk Dialog
  static TextStyle dialogTitle = heading3;
  static TextStyle dialogContent = bodyMedium;
  
  // Text untuk Snackbar
  static TextStyle snackbar = bodyMedium.copyWith(color: AppColors.white);
  
  // ============================================
  // RESPONSIVE TEXT SIZES (Optional)
  // ============================================
  
  // Method untuk mendapatkan text style responsive berdasarkan screen width
  static TextStyle getResponsiveHeading1(double screenWidth) {
    double fontSize = screenWidth < 360 ? 28 : (screenWidth < 600 ? 32 : 36);
    return heading1.copyWith(fontSize: fontSize);
  }
  
  static TextStyle getResponsiveHeading2(double screenWidth) {
    double fontSize = screenWidth < 360 ? 20 : (screenWidth < 600 ? 24 : 28);
    return heading2.copyWith(fontSize: fontSize);
  }
  
  static TextStyle getResponsiveBodyLarge(double screenWidth) {
    double fontSize = screenWidth < 360 ? 14 : (screenWidth < 600 ? 16 : 18);
    return bodyLarge.copyWith(fontSize: fontSize);
  }
}