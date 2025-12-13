import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class AppTextStyles {
  // Headlines
  static final TextStyle headline = GoogleFonts.cairo(
    fontSize: 24.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static final TextStyle headline2 = GoogleFonts.cairo(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Body text
  static final TextStyle body = GoogleFonts.cairo(
    fontSize: 16.sp,
    color: AppColors.textPrimary,
  );

  static final TextStyle bodyBold = GoogleFonts.cairo(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  // Captions
  static final TextStyle caption = GoogleFonts.cairo(
    fontSize: 12.sp,
    color: AppColors.textSecondary,
  );

  static final TextStyle captionBold = GoogleFonts.cairo(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  // Special text styles
  static final TextStyle buttonText = GoogleFonts.cairo(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textOnPrimary,
  );

  static final TextStyle errorText = GoogleFonts.cairo(
    fontSize: 14.sp,
    color: AppColors.error,
  );

  static final TextStyle successText = GoogleFonts.cairo(
    fontSize: 14.sp,
    color: AppColors.success,
  );
}
// في الويدجات
// Text('عنوان رئيسي', style: AppTextStyles.headline),
// Text('نص عادي', style: AppTextStyles.body),
// Text('نص مساعد', style: AppTextStyles.caption),
// Text('زر', style: AppTextStyles.buttonText),
// Text('خطأ', style: AppTextStyles.errorText),