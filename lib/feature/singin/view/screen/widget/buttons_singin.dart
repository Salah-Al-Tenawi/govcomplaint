import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/feature/singin/view/manger/cubit/singin_cubit.dart';

class ButtonsSingin extends StatelessWidget {
  final TextEditingController firstname;
  final TextEditingController lastname;
  final TextEditingController email;
  final TextEditingController password;
  final TextEditingController passwordConfirm;
  final GlobalKey<FormState> formKey;

  const ButtonsSingin({
    super.key,
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
    required this.passwordConfirm,
    required this.formKey,
  });
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SinginCubit, SinginState>(
      listener: (context, state) {
        if (state is SingInGoToverfiyEmail) {
          Get.offAllNamed(RouteName.verfiyemail, arguments: email.text);
        }
        if (state is SinginErorr) {
          final erorr = state.eroor.erorr ?? "";
          if (erorr.contains(
            "A verification code has already been sent to this email",
          )) {
            Get.offAllNamed(RouteName.verfiyemail, arguments: email.text);
            return;
          }

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "${state.eroor.message}${state.eroor.retyafter ?? ""}",
              ),
              behavior: SnackBarBehavior.floating,
            ),
          );

          context.read<SinginCubit>().emit(SinginInitial());
        }

        if (state is SinginGoTologin) {
          Get.toNamed(RouteName.login);
        }
      },
      builder: (context, state) {
        return state is SinginLoading
            ? CircularProgressIndicator()
            : Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<SinginCubit>().singin(
                          firstname.text,
                          lastname.text,
                          email.text,
                          password.text,
                          passwordConfirm.text,
                        );
                      }
                    },
                    child: Text("إنشاء حساب", style: AppTextStyles.buttonText),
                  ),
                  SizedBox(height: 5.h),
                  TextButton(
                    onPressed: () {
                      context.read<SinginCubit>().gotoLogin();
                    },
                    child: Text(
                      "تسجيل دخول",
                      style: AppTextStyles.body.copyWith(
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ],
              );
      },
    );
  }
}
