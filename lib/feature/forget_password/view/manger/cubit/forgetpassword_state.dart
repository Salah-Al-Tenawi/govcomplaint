part of 'forgetpassword_cubit.dart';

sealed class ForgetpasswordState extends Equatable {
  const ForgetpasswordState();

  @override
  List<Object> get props => [];
}

final class ForgetpasswordInitial extends ForgetpasswordState {}

final class ForgetPasswordLoading extends ForgetpasswordState {}

final class ForgetPasswordSucc extends ForgetpasswordState {
  final String message;

  const ForgetPasswordSucc({required this.message});
}

final class ForgetPasswordErorr extends ForgetpasswordState {
  final String message;

  const ForgetPasswordErorr({required this.message});
}