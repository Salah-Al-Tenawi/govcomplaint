import 'package:govcomplaint/core/api/api_end_points.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';

class ForgetPasswordRemoteDataSource {
  final DioConSumer api;

  ForgetPasswordRemoteDataSource({required this.api});
  Future<dynamic> sendEmail(String email) async {
    final response = await api.post(ApiEndPoint.forgetPassword, data: {});
  }

  Future<dynamic> verfiyEmail(String email, String otp) async {
    final response = await api.post(
      ApiEndPoint.forgetPassword,
      data: {ApiKey.email: email, ApiKey.code: otp},
    );
    return response;
  }

  Future<dynamic> newPassword(String email, String password, rePassword) async {
    final response = await api.post(
      ApiEndPoint.newPassword,
      data: {
        ApiKey.email: email,
        ApiKey.password: password,
        ApiKey.passwordConfirm: rePassword,
      },
    );
    return response;
  }
}

// {
//     "email": "john@example.com",
//     "code": "749784"
// }
