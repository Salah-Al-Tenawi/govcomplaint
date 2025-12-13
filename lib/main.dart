import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:govcomplaint/core/route/route_app.dart';
import 'package:govcomplaint/core/route/route_name.dart';
import 'package:govcomplaint/core/services/cubit_observer.dart';
import 'package:govcomplaint/core/services/hive_services.dart';
import 'package:govcomplaint/core/services/locator_ser.dart';
import 'package:govcomplaint/core/them/app_them.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  locatorService();
  await HiveService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          initialRoute: RouteName.home,
          theme: AppTheme.lightTheme,
          getPages: appRoute,
          debugShowCheckedModeBanner: false,
          textDirection: TextDirection.rtl,
        );
      },
    );
  }
}
