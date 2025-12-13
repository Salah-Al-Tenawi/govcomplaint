import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'complaint_form_state.dart';

class ComplaintFormCubit extends Cubit<ComplaintFormState> {
  ComplaintFormCubit() : super(ComplaintFormInitial());
}
