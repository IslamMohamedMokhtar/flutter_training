import 'package:training_flutter/model/login/login_request.dart';
import '../../repository/login/login_repository.dart';
import 'login_use_case.dart';

class LoginUseCaseImpl implements LoginUseCase{
  final LoginRepository _loginRepository;
  LoginUseCaseImpl(this._loginRepository);
  @override
  Future<String?> login(LoginRequest request) {
    return _loginRepository.login(request);
  }
  
}