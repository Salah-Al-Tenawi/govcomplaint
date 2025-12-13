import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

abstract class LoginRepo {
  Future<Either<Filuar, UserModel>> login(String email, String password);
}
