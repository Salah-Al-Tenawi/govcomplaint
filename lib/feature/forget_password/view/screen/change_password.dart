import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/widget/custom_text_form_field.dart';
import 'package:govcomplaint/feature/forget_password/view/manger/cubit/forgetpassword_cubit.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/logo.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  late TextEditingController password;
  late TextEditingController configpassword;
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  void initState() {
    super.initState();
    password = TextEditingController();
    configpassword = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            SizedBox(height: 50.h),
            Logo(),
            SizedBox(height: 60.h),
            CustomTextformfild(
              title: "كلمة المرور الجديدة ",
              controller: password,
            ),
            CustomTextformfild(
              title: "كلمة المرور الجديدة ",
              controller: configpassword,
            ),
            SizedBox(height: 80.h),
            BlocConsumer<ForgetpasswordCubit, ForgetpasswordState>(
              listener: (context, state) {
                if (state is ForgetPasswordSucc) {
                  Get.toNamed(RouteName.login);
                }
              },
              builder: (context, state) {
                if (state is ForgetPasswordLoading) {
                  return CircularProgressIndicator();
                }
                return ElevatedButton(
                  onPressed: () async {
                    await context.read<ForgetpasswordCubit>().changePassword(
                      password.text,
                      configpassword.text,
                    );
                  },
                  child: Text("تأكيد"),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
