import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/login/login_state.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState(LoginStateData(emailValid: true, passwordValid: true, isLoading: false))) {
    on<ValidateEmail>((event, emit) {
      bool isValid = event.email.length > 8;
      emit(state.copy(stateData: state.stateData.copy(emailValid: isValid)));
    });

    on<ValidatePassword>((event, emit) {
      bool isValid = event.password.length > 8;
      emit(state.copy(stateData: state.stateData.copy(passwordValid: isValid)));
    });
  }
}
