import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/app_text.dart';

class HeadLineComplaintForm extends StatelessWidget {
  const HeadLineComplaintForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("نموذج الشكوى", style: AppTextStyles.headline),
        SizedBox(height: 10.h),
        Text(
          "قم بتعبئة الحقول المطلوبة مع وصف الشكوى و رفع الصور او الوثائق اللازمة إن وجدت ",
          style: AppTextStyles.captionBold,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
