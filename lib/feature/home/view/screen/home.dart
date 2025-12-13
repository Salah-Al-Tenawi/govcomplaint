import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';
import 'package:govcomplaint/core/widget/home_appbar_dicoration.dart';
import 'package:govcomplaint/feature/home/view/screen/widget/appbar_child.dart';
import 'package:govcomplaint/feature/home/view/screen/widget/home_action_item.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.scaffoldBackground,
        appBar: HomeAppbarDicoration(child: const AppbarChild()),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),

              Text("مرحباً بكم", style: AppTextStyles.headline),

              SizedBox(height: 8.h),

              Text(
                "يمكنكم تقديم الشكاوى ومتابعتها بسهولة",
                style: AppTextStyles.body,
              ),

              SizedBox(height: 80.h),

              InkWell(
                onTap: () {
                  Get.toNamed(RouteName.complaintForm);
                },
                splashColor: AppColors.iconPrimary,
                child: HomeActionItem(
                  icon: Icons.edit_document,
                  title: "تقديم شكوى جديدة",
                  subtitle: "ابدأ الآن",
                ),
              ),

              SizedBox(height: 20.h),
              InkWell(
                splashColor: AppColors.iconPrimary,

                onTap: () {
                  Get.toNamed(RouteName.complaintsRegister);
                },
                child: HomeActionItem(
                  icon: Icons.folder_open,
                  title: "سجل الشكاوى",
                  subtitle: "متابعة الحالات",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
