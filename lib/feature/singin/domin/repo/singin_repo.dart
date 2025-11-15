import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

abstract class SinginRepo {
  Future<Either<Filuar, UserModel>> singin(
    String firstname,
    String lastName,
    String email,
    String password,
    String rePassword,
  );
}
