import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/excptions.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/login/data/data_source/login_remote_data_source.dart';
import 'package:govcomplaint/feature/login/domain/repo/login_repo.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

class LoginRepoIm extends LoginRepo {
  final LoginRemoteDataSource _remoteDataSource;

  LoginRepoIm(LoginRemoteDataSource remoteDataSource)
    : _remoteDataSource = remoteDataSource;
  @override
  Future<Either<Filuar, UserModel>> login(String email, String password) async {
    try {
      final response = await _remoteDataSource.login(email, password);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }
}
