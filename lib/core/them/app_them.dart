import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    // Main colors
    primaryColor: AppColors.primaryGold,
    scaffoldBackgroundColor: AppColors.scaffoldBackground,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryGold,
      secondary: AppColors.secondaryDarkTeal,
      surface: AppColors.scaffoldBackground,
      background: AppColors.scaffoldBackground,
      onPrimary: AppColors.textOnPrimary,
      onSecondary: AppColors.textOnSecondary,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
      onError: AppColors.white,
    ),

    // Text theme
    textTheme: TextTheme(
      displayLarge: AppTextStyles.headline,
      bodyLarge: AppTextStyles.body,
      bodySmall: AppTextStyles.caption,
    ),

    // AppBar theme
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.secondaryDarkTeal,
      elevation: 0,
      titleTextStyle: GoogleFonts.cairo(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.textSecondary,
      ),
      iconTheme: const IconThemeData(color: AppColors.iconPrimary),
    ),

    // Elevated Button styling
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryGold,
        foregroundColor: AppColors.textOnPrimary,
        disabledBackgroundColor: AppColors.primaryGold.withOpacity(0.5),
        disabledForegroundColor: AppColors.textOnPrimary.withOpacity(0.7),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
        textStyle: GoogleFonts.cairo(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.r),
        ),
        elevation: 2,
        shadowColor: AppColors.primaryGold.withOpacity(0.3),
        minimumSize: Size(120.w, 50.h),
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.secondaryDarkTeal,
      selectedItemColor: AppColors.primaryGold,
      unselectedItemColor: AppColors.textSecondary,
    ),

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryGold,
      foregroundColor: AppColors.textOnPrimary,
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cardBackground.withOpacity(0.8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.r),
        borderSide: const BorderSide(color: AppColors.primaryGold, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      labelStyle: GoogleFonts.cairo(color: AppColors.textSecondary),
      hintStyle: GoogleFonts.cairo(
        color: AppColors.textSecondary.withOpacity(0.7),
      ),
    ),
  );
}

// class AppTheme {
//   static ThemeData lightTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.light,

//     // Main colors
//     primaryColor: AppColors.primary,
//     scaffoldBackgroundColor: AppColors.scaffoldBackground,

//     colorScheme: ColorScheme.light(
//       primary: AppColors.primary,
//       secondary: AppColors.secondary,
//       surface: AppColors.scaffoldBackground,
//       background: AppColors.scaffoldBackground,
//       onPrimary: Colors.white, // لون النص على العناصر الأساسية
//       onSecondary: Colors.white, // لون النص على العناصر الثانوية
//     ),

//     // Text theme
//     textTheme: TextTheme(
//       displayLarge: AppTextStyles.headline,
//       displayMedium: AppTextStyles.headline.copyWith(fontSize: 24.sp),
//       titleLarge: GoogleFonts.cairo(
//         fontSize: 20.sp,
//         fontWeight: FontWeight.w600,
//         color: AppColors.textPrimary,
//       ),
//       bodyLarge: AppTextStyles.body,
//       bodyMedium: AppTextStyles.body.copyWith(fontSize: 14.sp),
//       bodySmall: AppTextStyles.caption,
//       labelLarge: GoogleFonts.cairo(
//         fontSize: 16.sp,
//         fontWeight: FontWeight.w600,
//         color: Colors.white,
//       ),
//     ),

//     // AppBar theme
//     appBarTheme: AppBarTheme(
//       backgroundColor: AppColors.primary,
//       elevation: 0,
//       titleTextStyle: GoogleFonts.cairo(
//         fontSize: 20.sp,
//         fontWeight: FontWeight.bold,
//         color: Colors.white,
//       ),
//       iconTheme: const IconThemeData(color: Colors.white),
//     ),

//     // Elevated Button Theme
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white, // لون النص والأيقونات
//         disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
//         disabledForegroundColor: Colors.white70,
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
//         textStyle: GoogleFonts.cairo(
//           fontSize: 16.sp,
//           fontWeight: FontWeight.w600,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10.r),
//         ),
//         elevation: 2,
//         shadowColor: AppColors.primary.withOpacity(0.3),
//       ),
//     ),

//     // Text Button Theme
//     textButtonTheme: TextButtonThemeData(
//       style: TextButton.styleFrom(
//         foregroundColor: AppColors.primary,
//         textStyle: GoogleFonts.cairo(
//           fontSize: 14.sp,
//           fontWeight: FontWeight.w500,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8.r),
//         ),
//       ),
//     ),

//     // Outlined Button Theme
//     outlinedButtonTheme: OutlinedButtonThemeData(
//       style: OutlinedButton.styleFrom(
//         foregroundColor: AppColors.primary,
//         side: BorderSide(color: AppColors.primary, width: 1.w),
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
//         textStyle: GoogleFonts.cairo(
//           fontSize: 16.sp,
//           fontWeight: FontWeight.w600,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(10.r),
//         ),
//       ),
//     ),

//     // Input Decoration Theme
//     inputDecorationTheme: InputDecorationTheme(
//       filled: true,
//       fillColor: Colors.grey[50],
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12.r),
//         borderSide: BorderSide(color: Colors.grey[300]!),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12.r),
//         borderSide: BorderSide(color: Colors.grey[300]!),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12.r),
//         borderSide: BorderSide(color: AppColors.primary, width: 1.5.w),
//       ),
//       errorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(12.r),
//         borderSide: const BorderSide(color: Colors.red),
//       ),
//       contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//       hintStyle: GoogleFonts.cairo(
//         color: Colors.grey[600],
//         fontSize: 14.sp,
//       ),
//       labelStyle: GoogleFonts.cairo(
//         color: AppColors.textPrimary,
//         fontSize: 14.sp,
//       ),
//     ),

//     // Card Theme
//     cardTheme: CardTheme(
//       color: Colors.white,
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//       margin: EdgeInsets.symmetric(vertical: 8.h),
//     ),

//     // Dialog Theme
//     dialogTheme: DialogTheme(
//       backgroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16.r),
//       ),
//       titleTextStyle: GoogleFonts.cairo(
//         fontSize: 18.sp,
//         fontWeight: FontWeight.bold,
//         color: AppColors.textPrimary,
//       ),
//       contentTextStyle: GoogleFonts.cairo(
//         fontSize: 14.sp,
//         color: AppColors.textPrimary,
//       ),
//     ),

//     // Floating Action Button Theme
//     floatingActionButtonTheme: FloatingActionButtonThemeData(
//       backgroundColor: AppColors.primary,
//       foregroundColor: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12.r),
//       ),
//     ),
//   );
// }
