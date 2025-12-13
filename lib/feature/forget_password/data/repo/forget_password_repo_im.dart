import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/excptions.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/forget_password/data/data_source/forget_password_remote_data_source.dart';
import 'package:govcomplaint/feature/forget_password/domain/repo/forget_password_repo.dart';

class ForgetPasswordRepoIm extends ForgetPasswordRepo {
  final ForgetPasswordRemoteDataSource _remoteDataSource;

  ForgetPasswordRepoIm({
    required ForgetPasswordRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;
  @override
  Future<Either<Filuar, dynamic>> sendEmail(String email) async {
    try {
      final response = await _remoteDataSource.sendEmail(email);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  } 

  Future<Either<Filuar, dynamic>> verfiyEmail(String email ,String code) async {
    try {
      final response = await _remoteDataSource.verfiyEmail(email,code);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }

  Future<Either<Filuar, dynamic>> changePassword(String email ,String password ,String rePassword) async {
    try {
      final response = await _remoteDataSource.newPassword(email,password,rePassword);
      return right(response);
    } on ServerExpcptions catch (e) {
      return left(e.error);
    }
  }
}
