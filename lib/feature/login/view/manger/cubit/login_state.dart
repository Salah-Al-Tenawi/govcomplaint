part of 'login_cubit.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}

final class LoginInitial extends LoginState {}

final class LoginErorr extends LoginState {
  final String message;

  const LoginErorr({required this.message});
}

final class LoginSuccses extends LoginState {
  final UserModel user;

  const LoginSuccses({required this.user});
}
final class LoginLoading extends LoginState{}

final class LoginGotoForgetpassword extends LoginState{}
final class LoginGotoSingin extends LoginState{}
