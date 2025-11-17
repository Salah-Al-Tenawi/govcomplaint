import 'package:flutter/material.dart';
import 'package:govcomplaint/core/constant/image_url.dart';

class Singin extends StatelessWidget {
  const Singin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      body: Column(children: [ 
        Image.asset(ImageUrl.logo)
      ],),
    );
  }
}