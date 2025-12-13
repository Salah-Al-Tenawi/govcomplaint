// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:govcomplaint/core/errors/filuar.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';
import 'package:govcomplaint/feature/singin/data/repo/singin_repo_im.dart';

part 'singin_state.dart';

class SinginCubit extends Cubit<SinginState> {
  SinginCubit(this.repo) : super(SinginInitial());

  final SinginRepoIm repo;
  void reset() {
    emit(SinginInitial());
  }

  singin(
    String firstname,
    String lastName,
    String email,
    String password,
    String rePassword,
  ) async {
    emit(SinginLoading());
    final response = await repo.singin(
      firstname,
      lastName,
      email,
      password,
      rePassword,
    );
    response.fold(
      (erorr) {
        emit(SinginErorr(eroor: erorr));
      },
      (succ) {
        emit(SingInGoToverfiyEmail());
      },
    );
  }

  verfiyEmail(String email, String code) async {
    emit(
      SinginSuccses(
        user: UserModel(
          firstName: "firstName",
          lastName: "lastName",
          email: email,
          password: "password",
          repassword: "repassword",
        ),
      ),
    );
    // final response = await repo.verfiYEmail(email, code);
    // response.fold(
    //   (erorr) {
    //     emit(SinginErorr(eroor: erorr));
    //   },
    //   (user) {
    //     emit(SinginSuccses(user: user));
    //   },
    // );
  }

  resendOtp(String email) async {
    emit(SinginLoading());
    final response = await repo.resendOtp(email);
    response.fold(
      (erorr) {
        emit(SinginErorr(eroor: erorr));
      },
      (succ) {
        emit(SinginSuccResendOtp());
      },
    );
  }

  gotoLogin() {
    emit(SinginGoTologin());
    emit(SinginInitial());
  }
}
