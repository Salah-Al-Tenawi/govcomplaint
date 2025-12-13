import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';
import 'package:govcomplaint/feature/Complaint%20form/view/manger/cubit/complaint_form_cubit.dart';
import 'package:govcomplaint/feature/Complaint%20form/view/screen/complaint_form.dart';
import 'package:govcomplaint/feature/complaints%20register/view/screen/complaints_register.dart';
import 'package:govcomplaint/feature/complaints%20register/view/screen/widget/cubit/complaints_register_cubit.dart';
import 'package:govcomplaint/feature/forget_password/data/data_source/forget_password_remote_data_source.dart';
import 'package:govcomplaint/feature/forget_password/data/repo/forget_password_repo_im.dart';
import 'package:govcomplaint/feature/forget_password/view/manger/cubit/forgetpassword_cubit.dart';
import 'package:govcomplaint/feature/forget_password/view/screen/change_password.dart';
import 'package:govcomplaint/feature/forget_password/view/screen/enter_otp.dart';
import 'package:govcomplaint/feature/forget_password/view/screen/forget_password.dart';
import 'package:govcomplaint/feature/home/view/manger/cubit/home_cubit.dart';
import 'package:govcomplaint/feature/home/view/screen/home.dart';
import 'package:govcomplaint/feature/login/data/data_source/login_remote_data_source.dart';
import 'package:govcomplaint/feature/login/data/repo/login_repo_im.dart';
import 'package:govcomplaint/feature/login/view/manger/cubit/login_cubit.dart';
import 'package:govcomplaint/feature/login/view/screen/login.dart';
import 'package:govcomplaint/feature/singin/data/data_source/singin_remote_data_source.dart';
import 'package:govcomplaint/feature/singin/data/repo/singin_repo_im.dart';
import 'package:govcomplaint/feature/singin/view/manger/cubit/singin_cubit.dart';
import 'package:govcomplaint/feature/singin/view/screen/singin.dart';
import 'package:govcomplaint/feature/singin/view/screen/verfiy_email.dart';
import 'route_name.dart';

List<GetPage<dynamic>> appRoute = [
  // GetPage(
  //   name: RouteName.splashView,
  //   page: () => BlocProvider(
  //     create: (context) => SplashCubit(),
  //     child: const SplashScreen(),
  //   ),
  // ),
  GetPage(
    name: RouteName.login,
    page: () => BlocProvider(
      create: (context) =>
          LoginCubit(LoginRepoIm(LoginRemoteDataSource(DioConSumer()))),
      child: const Login(),
    ),
  ),
  GetPage(
    name: RouteName.singin,
    page: () => BlocProvider(
      create: (context) =>
          SinginCubit(SinginRepoIm(SinginRemoteDataSource(DioConSumer()))),
      child: const Singin(),
    ),
  ),
GetPage(
    name: RouteName.verfiyemail,
    page: () => BlocProvider(
      create: (context) =>
          SinginCubit(SinginRepoIm(SinginRemoteDataSource(DioConSumer()))),
      child: const VerfiyEmail(),
    ),
  ),

  GetPage(
    name: RouteName.forgetPassword,
    page: () => BlocProvider(
      create: (context) => ForgetpasswordCubit(
        ForgetPasswordRepoIm(
          remoteDataSource: ForgetPasswordRemoteDataSource(api: DioConSumer()),
        ),
      ),
      child: const ForgetPassword(),
    ),
  ),
  GetPage(
    name: RouteName.enterOtp,
    page: () => BlocProvider(
      create: (context) => ForgetpasswordCubit(
        ForgetPasswordRepoIm(
          remoteDataSource: ForgetPasswordRemoteDataSource(api: DioConSumer()),
        ),
      ),
      child: const EnterOtp(),
    ),
  ),
  
  GetPage(
    name: RouteName.changepassword,
    page: () => BlocProvider(
      create: (context) => ForgetpasswordCubit(
        ForgetPasswordRepoIm(
          remoteDataSource: ForgetPasswordRemoteDataSource(api: DioConSumer()),
        ),
      ),
      child: const ChangePassword(),
    ),
  ),
  GetPage(
    name: RouteName.home,
    page: () =>
        BlocProvider(create: (context) => HomeCubit(), child: const Home()),
  ),
  GetPage(
    name: RouteName.complaintForm,
    page: () =>
        BlocProvider(create: (context) => ComplaintFormCubit(), child: const ComplaintForm()),
  ),


  GetPage(
    name: RouteName.complaintsRegister,
    page: () =>
        BlocProvider(create: (context) => ComplaintsRegisterCubit() , child: const ComplaintsRegister()),
  ),


];
