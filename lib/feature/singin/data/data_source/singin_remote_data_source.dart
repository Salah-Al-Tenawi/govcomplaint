import 'package:govcomplaint/core/api/api_end_points.dart';
import 'package:govcomplaint/core/api/dio_consumer.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

class SinginRemoteDataSource {
  final DioConSumer api;

  SinginRemoteDataSource(this.api);

  Future<UserModel> singing(
    String firstName,
    String lastName,
    String email,
    String password,
    String repassword,
  ) async {
    final response = await api.post(ApiEndPoint.singin, data: {});
    final user = UserModel.fromJson(response);
    return user;
  }
}
