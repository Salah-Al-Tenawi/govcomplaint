import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/utils/input_valid.dart';
import 'package:govcomplaint/core/widget/custom_text_form_field.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/logo.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final TextEditingController email = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Logo(),

            SizedBox(height: 100.h),
            CustomTextformfild(
              validator: (val) => inputvaild(val!, "email", 20, 10),
              keyboardType: TextInputType.emailAddress,
              icon: const Icon(Icons.email_outlined),
              title: "البريد الإلكتروني",
              controller: email,
            ),
            SizedBox(height: 10.h),
            Align(
              alignment: Alignment.topCenter,
              child: Text(
                "أدخل البريد الالكتروني الخاص بك هنا ",
                style: AppTextStyles.caption,
              ),
            ),

            SizedBox(height: 100.h),
            ElevatedButton(onPressed: () {}, child: Text("تأكيد")),
          ],
        ),
      ),
    );
  }
}
