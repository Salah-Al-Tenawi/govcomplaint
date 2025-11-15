import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';
import 'package:govcomplaint/feature/singin/domin/repo/singin_repo.dart';

class SinginRepoIm  extends SinginRepo {
  @override
  Future<Either<Filuar, UserModel>> singin(String firstname, String lastName, String email, String password, String rePassword) {
    
    throw UnimplementedError();
  }
}