import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/constant/image_url.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class AppbarChild extends StatelessWidget {
  const AppbarChild({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "الجمهورية العربية السورية",
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      "وزارة الداخلية",
                      style: AppTextStyles.bodyBold.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      "نظام إدارة الشكاوى العام",
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.textPrimary.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_none,
                  color: AppColors.primaryGold,
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(ImageUrl.syriaFlag),
                radius: 18.sp,
              ),
              SizedBox(width: 12.w),
              Image.asset(
                ImageUrl.logoblack,
                width: 42.sp,
                height: 42.sp,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
