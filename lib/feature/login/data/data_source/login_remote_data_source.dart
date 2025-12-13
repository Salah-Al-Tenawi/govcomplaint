import 'package:govcomplaint/core/api/api_end_points.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

class LoginRemoteDataSource {
  final DioConSumer api;

  LoginRemoteDataSource( this.api);
  Future<UserModel> login(String email, String password) async {
    final response = await api.post(
      ApiEndPoint.login,
      data: {ApiKey.email: email, ApiKey.password: password},
    );
    return UserModel.fromJson(response);
  }
}

