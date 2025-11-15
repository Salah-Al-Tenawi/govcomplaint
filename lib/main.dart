import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:govcomplaint/core/route/route_app.dart';
import 'package:govcomplaint/core/route/route_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      child: GetMaterialApp(
        initialRoute: RouteName.splashView,
        getPages: appRoute,
        debugShowCheckedModeBanner: false,
        textDirection: TextDirection.rtl,
      ),
    );
  }
}
