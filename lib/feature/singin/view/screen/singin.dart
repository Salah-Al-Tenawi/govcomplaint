import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/color_app.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/buttons_singin.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/logo.dart';
import 'package:govcomplaint/feature/singin/view/screen/widget/text_form_fields_sing_in.dart';

class Singin extends StatefulWidget {
  const Singin({super.key});

  @override
  State<Singin> createState() => _SinginState();
}

class _SinginState extends State<Singin> {
  final TextEditingController firstname = TextEditingController();
  final TextEditingController lastname = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController passwordConfirm = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              SizedBox(height: 40.h),
              const Logo(),
              SizedBox(height: 30.h),
              TextFormFieldsSingIn(
                firstname: firstname,
                lastname: lastname,
                email: email,
                password: password,
                passwordConfirm: passwordConfirm,
              ),
              SizedBox(height: 20.h),
              ButtonsSingin(
                formKey: formKey,
                firstname: firstname,
                lastname: lastname,
                email: email,
                password: password,
                passwordConfirm: passwordConfirm,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
