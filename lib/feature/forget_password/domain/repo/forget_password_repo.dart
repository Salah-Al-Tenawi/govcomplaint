import 'package:dartz/dartz.dart';
import 'package:govcomplaint/core/errors/filuar.dart';

abstract class ForgetPasswordRepo {
  Future<Either<Filuar, dynamic>> sendEmail(String email);
}
