import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/excptions.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/singin/data/data_source/singin_remote_data_source.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';
import 'package:govcomplaint/feature/singin/domin/repo/singin_repo.dart';

class SinginRepoIm extends SinginRepo {
  final SinginRemoteDataSource _remoteDataSource;

  SinginRepoIm(SinginRemoteDataSource remoteDataSource)
    : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Filuar, dynamic>> singin(
    String firstname,
    String lastName,
    String email,
    String password,
    String rePassword,
  ) async {
    try {
      final response = await _remoteDataSource.singing(
        firstname,
        lastName,
        email,
        password,
        rePassword,
      );
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }

  @override
  Future<Either<Filuar, UserModel>> verfiYEmail(
    String email,
    String code,
  ) async {
    try {
      final response = await _remoteDataSource.verfiYEmail(email, code);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }

  @override
  Future<Either<Filuar, dynamic>> resendOtp(String email) async {
    try {
      final response = await _remoteDataSource.resendOtp(email);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }
}
