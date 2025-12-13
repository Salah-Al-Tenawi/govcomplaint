import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:govcomplaint/core/them/app_text.dart';
import 'package:govcomplaint/core/them/color_app.dart';

class EnterOtp extends StatefulWidget {
  const EnterOtp({super.key});

  @override
  State<EnterOtp> createState() => _EnterOtpState();
}

class _EnterOtpState extends State<EnterOtp> {
  static const _otpFieldCount = 6;
  static const _borderWidth = 1.0;

  final List<TextStyle> _otpTextStyles = List.generate(
    _otpFieldCount,
    (index) => AppTextStyles.body,
  );

  void _onOtpChanged(String code) {
    print("change");
  }

  void _onOtpCompleted(String verificationCode) {
    print('complate');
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
      onCodeChanged: _onOtpChanged,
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
        GestureDetector(
          onTap: () {},
          child: Text('ارسل الرمز مجددا', style: AppTextStyles.captionBold),
        ),
      ],
    );
  }
}
