import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:govcomplaint/core/errors/handel_erorr_message.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/feature/login/view/manger/cubit/login_cubit.dart';
import 'package:govcomplaint/feature/login/view/screen/widget/text_form_field_login.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/logo.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 50.h),
              const Logo(),
              SizedBox(height: 60.h),
              TextFormFieldLogin(email: email, password: password),
              TextButton(
                onPressed: () {
                  context.read<LoginCubit>().emitForgetPassword();
                },
                child: Text(
                  "هل نسيت كلمة السر ؟ اضغط هنا",
                  style: AppTextStyles.caption,
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(height: 50.h),
              BlocConsumer<LoginCubit, LoginState>(
                listener: (context, state) {
                  if (state is LoginErorr) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.message),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );

                    context.read<LoginCubit>().emit(LoginInitial());
                  }
                  if (state is LoginSuccses) {
                    Get.offAllNamed(RouteName.home);
                  }
                  if (state is LoginGotoForgetpassword) {
                    Get.toNamed(RouteName.forgetPassword);
                  }
                  if (state is LoginGotoSingin) {
                    Get.toNamed(RouteName.singin);
                  }
                },
                builder: (context, state) {
                  if (state is LoginLoading) {
                    return CircularProgressIndicator();
                  }
                  return Column(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context.read<LoginCubit>().login(
                              email.text,
                              password.text,
                            );
                          }
                        },
                        child: Text("تسجيل دخول"),
                      ),
                      SizedBox(height: 5.h),
                      TextButton(
                        onPressed: () {
                          context.read<LoginCubit>().goTosingin();
                        },
                        child: Text(
                          "انشاء حساب",
                          style: AppTextStyles.body.copyWith(
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
