import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:govcomplaint/feature/login/data/repo/login_repo_im.dart';
import 'package:govcomplaint/feature/singin/data/model/user_model.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repo) : super(LoginInitial());
  final LoginRepoIm repo;

  login(String email, String password) async {
    emit(LoginLoading());
    final response = await repo.login(email, password);
    response.fold(
      (erorr) {
        emit(LoginErorr(message: erorr.message));
      },
      (user) {
        emit(LoginSuccses(user: user));
      },
    );
  }

  emitForgetPassword() {
    emit(LoginGotoForgetpassword());
    emit(LoginInitial());
  }

  goTosingin() {
    emit(LoginGotoSingin());
    emit(LoginInitial());
  }
}
