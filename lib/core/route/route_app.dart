
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:govcomplaint/feature/singin/view/screen/singin.dart';

import 'route_name.dart';

List<GetPage<dynamic>> appRoute = [
  // GetPage(
  //   name: RouteName.splashView,
  //   page: () => BlocProvider(
  //     create: (context) => SplashCubit(),
  //     child: const SplashScreen(),
  //   ),
  // ),
GetPage(name: RouteName.singin, page: ()=>Singin())

];
