import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class HomeActionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const HomeActionItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.primaryGold.withOpacity(0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.iconPrimary, size: 26.sp),

          SizedBox(width: 16.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.bodyBold),
                SizedBox(height: 4.h),
                Text(subtitle, style: AppTextStyles.caption),
              ],
            ),
          ),

          Icon(
            Icons.arrow_forward_ios,
            size: 16.sp,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
