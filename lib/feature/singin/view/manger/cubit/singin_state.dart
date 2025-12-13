part of 'singin_cubit.dart';

sealed class SinginState extends Equatable {
  const SinginState();

  @override
  List<Object> get props => [];
}

final class SinginInitial extends SinginState {}

final class SinginErorr extends SinginState {
  final Filuar eroor;

  const SinginErorr({required this.eroor});
}


final class SinginSuccses extends SinginState {
  final UserModel user;

  const SinginSuccses({required this.user});
}
final class SinginLoading extends SinginState{}
final class SingInGoToverfiyEmail extends SinginState{}

final class SinginGoTologin extends SinginState{}
final class SinginSuccResendOtp extends SinginState{}