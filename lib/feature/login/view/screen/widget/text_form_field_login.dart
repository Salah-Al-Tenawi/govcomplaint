import 'package:flutter/material.dart';
import 'package:govcomplaint/core/them/color_app.dart';
import 'package:govcomplaint/core/utils/input_valid.dart';
import 'package:govcomplaint/core/widget/custom_text_form_field.dart';

class TextFormFieldLogin extends StatelessWidget {
  final TextEditingController email;
  final TextEditingController password;
  const TextFormFieldLogin({
    super.key,
    required this.email,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextformfild(
          validator: (val) => inputvaild(val!, "email", 20, 10),
          keyboardType: TextInputType.emailAddress,
          icon: const Icon(Icons.email_outlined),
          title: "البريد الإلكتروني",
          controller: email,
        ),
        CustomTextformfild(
          validator: (val) => inputvaild(val!, "password", 35, 9),
          keyboardType: TextInputType.visiblePassword,
          scureText: true,
          icon: const Icon(Icons.lock_outline),
          title: "كلمة المرور",
          controller: password,
        ),
      ],
    );
  }
}
