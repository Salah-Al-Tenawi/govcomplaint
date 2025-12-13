import 'package:govcomplaint/core/api/api_end_points.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

class SinginRemoteDataSource {
  final DioConSumer api;

  SinginRemoteDataSource(this.api);

  Future<dynamic> singing(
    String firstName,
    String lastName,
    String email,
    String password,
    String repassword,
  ) async {
    final response = await api.post(
      ApiEndPoint.singin,
      data: {
        ApiKey.firstName: firstName,
        ApiKey.lastName: lastName,
        ApiKey.email: email,
        ApiKey.password: password,
        ApiKey.passwordConfirm: repassword,
      },
    );
    return response;
  }

  Future<UserModel> verfiYEmail(String email, String code) async {
    final response = await api.post(
      ApiEndPoint.verfiyEmail,
      data: {ApiKey.email: email, ApiKey.code: code},
    );
    return UserModel.fromJson(response);
  }

  Future<dynamic> resendOtp(String email) async {
    final response = await api.post(
      ApiEndPoint.resendOtp,
      data: {ApiKey.email: email},
    );
    return response;
  }
}
