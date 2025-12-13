import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';
import 'package:govcomplaint/core/widget/custom_drop_down_button.dart';
import 'package:govcomplaint/feature/Complaint%20form/view/screen/widget/head_line_complaint_from.dart';

class ComplaintForm extends StatefulWidget {
  const ComplaintForm({super.key});

  @override
  State<ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<ComplaintForm> {
  final TextEditingController descrption = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Form(
          key: formKey,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 10.w),
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                HeadLineComplaintForm(),
                CustomDropDownButton(
                  filled: true,
                  fillColor: AppColors.cardBackground,
                  hintText: "نوع الشكوى",
                  items: [],
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                ),
                CustomDropDownButton(
                  filled: true,
                  fillColor: AppColors.cardBackground,
                  textStyle: AppTextStyles.body.copyWith(
                    color: AppColors.primaryGold,
                  ),
                  hintText: "الجهة",
                  items: [],
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                ),
                CustomDropDownButton(
                  filled: true,
                  fillColor: AppColors.cardBackground,
                  hintText: "الموقع",
                  items: [],
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
