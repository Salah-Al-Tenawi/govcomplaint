import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';
import 'package:govcomplaint/feature/singin/view/manger/cubit/singin_cubit.dart';

class VerfiyEmail extends StatefulWidget {
  const VerfiyEmail({super.key});

  @override
  State<VerfiyEmail> createState() => _VerfiyEmailState();
}

class _VerfiyEmailState extends State<VerfiyEmail> {
  static const _otpFieldCount = 6;
  static const _borderWidth = 1.0;
  late final String email;

  @override
  void initState() {
    super.initState();
    email = Get.arguments as String;
  }

  final List<TextStyle> _otpTextStyles = List.generate(
    _otpFieldCount,
    (index) => AppTextStyles.body,
  );

  void _onOtpCompleted(String verificationCode) {
    context.read<SinginCubit>().verfiyEmail(email, verificationCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildOtpTitle(),
              SizedBox(height: 70.h),
              _buildOtpField(),
              SizedBox(height: 70.h),
              _buildResendCodeButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpTitle() {
    return Column(
      children: [
        Text('ادخل رمز التحقق', style: AppTextStyles.headline2),
        SizedBox(height: 8.h),
        Text(
          'لقد ارسلنا رمز التحقق على البريد الالكتروني الخاص بك',
          style: AppTextStyles.captionBold.copyWith(),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildOtpField() {
    return OtpTextField(
      numberOfFields: _otpFieldCount,
      borderColor: AppColors.primaryGold,
      focusedBorderColor: AppColors.primaryGold,
      styles: _otpTextStyles,
      showFieldAsBox: false,
      borderWidth: _borderWidth,

      onSubmit: _onOtpCompleted,
    );
  }

  Widget _buildResendCodeButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "لم تتلقى رمز التحقق ؟ ",
          style: AppTextStyles.caption.copyWith(color: AppColors.textPrimary),
        ),
        BlocConsumer<SinginCubit, SinginState>(
          listener: (context, state) {
            if (state is SinginSuccses) {
              Get.offAllNamed(RouteName.home);
            }
            if (state is SinginSuccResendOtp) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("تم ارسال رمز التحقق بنجاح"),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
          builder: (context, state) {
            return state is SinginLoading
                ? SizedBox(
                    width: 10.w, // العرض المطلوب
                    height: 5.h, 
                    child: CircularProgressIndicator(),
                  )
                : GestureDetector(
                    onTap: () {
                      context.read<SinginCubit>().resendOtp(email);
                    },
                    child: Text(
                      'ارسل الرمز مجددا',
                      style: AppTextStyles.captionBold,
                    ),
                  );
          },
        ),
      ],
    );
  }
}
