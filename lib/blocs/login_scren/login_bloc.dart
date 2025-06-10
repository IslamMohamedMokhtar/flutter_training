import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:training_flutter/model/login/login_request.dart';
import 'package:training_flutter/utils/app_router.dart';
import 'package:training_flutter/utils/share_preferences_helper.dart';
import '../../data/useCase/Login/login_use_case.dart';
import '../../model/login/login_state.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase _leaveRequestUseCase;
  final SharedPreferencesHelper _sharedPreferencesHelper;

  LoginBloc(this._leaveRequestUseCase, this._sharedPreferencesHelper)
    : super(
        LoginState(
          LoginStateData(
            emailValid: true,
            passwordValid: true,
            isLoading: false,
          ),
        ),
      ) {
    on<ValidateEmail>((event, emit) => _validateEmail(event, emit));

    on<ValidatePassword>((event, emit) => _validatePassword(emit));

    on<LoginButtonPressed>((event, emit) => _login(event, emit));
  }

  void _validateEmail(ValidateEmail event, Emitter<LoginState> emit) {
    bool isValid = event.email.length > 8;
    emit(state.copy(stateData: state.stateData.copy(emailValid: isValid)));
  }

  Future<void> _login(
    LoginButtonPressed event,
    Emitter<LoginState> emit,
  ) async {
    final isEmailValid = event.email.length > 8;
    final isPasswordValid = true;

    emit(
      state.copy(
        stateData: state.stateData.copy(
          emailValid: isEmailValid,
          passwordValid: isPasswordValid,
          isLoading: true,
        ),
      ),
    );

    if (isEmailValid && isPasswordValid) {
      final token = await _leaveRequestUseCase.login(
        LoginRequest(email: event.email, password: event.password),
      );
      if (token != null) {
        _sharedPreferencesHelper.saveToken(token);
        emit(state.copy(stateData: state.stateData.copy(isLoading: false)));
        AppRouter.router.go(AppRouter.dashboardPath);
      } else
        emit(state.copy(stateData: state.stateData.copy(isLoading: false)));
    } else {
      emit(state.copy(stateData: state.stateData.copy(isLoading: false)));
    }
  }

  void _validatePassword(Emitter<LoginState> emit) {
    bool isValid = true;
    emit(state.copy(stateData: state.stateData.copy(passwordValid: isValid)));
  }
}
