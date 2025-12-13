import 'package:bloc/bloc.dart'; 
import 'package:equatable/equatable.dart';
import 'package:govcomplaint/feature/forget_password/data/repo/forget_password_repo_im.dart';

part 'forgetpassword_state.dart';

class ForgetpasswordCubit extends Cubit<ForgetpasswordState> {
  ForgetpasswordCubit(this._repo) : super(ForgetpasswordInitial());
  final ForgetPasswordRepoIm _repo;

  sendEmail(String email) async {
    emit(ForgetPasswordLoading());
    final response = await _repo.sendEmail(email);

    response.fold(
      (erorr) {
        emit(ForgetPasswordErorr(message: erorr.message));
      },
      (succ) {
        emit(ForgetPasswordSucc(message: succ));
      },
    );
  }


  checkOtp( String email,String otp )async{ 

  }
  changePassword(String password ,String configPassword){}
}
