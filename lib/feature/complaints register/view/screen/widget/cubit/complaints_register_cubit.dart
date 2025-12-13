import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'complaints_register_state.dart';

class ComplaintsRegisterCubit extends Cubit<ComplaintsRegisterState> {
  ComplaintsRegisterCubit() : super(ComplaintsRegisterInitial());
}
