import 'package:flutter/material.dart';
import 'package:govcomplaint/core/constant/image_url.dart';
import 'package:govcomplaint/core/them/app_text.dart';

class Logo extends StatelessWidget {
  
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(ImageUrl.logo, width: 150),
        Text(
          "الجمهورية العربية السورية ",
          style: AppTextStyles.headline
        ),
        Text(
          "نظام إدارةالشكاوي العام ",
          style:AppTextStyles.body
        ),
      ],
    );
  }
}
