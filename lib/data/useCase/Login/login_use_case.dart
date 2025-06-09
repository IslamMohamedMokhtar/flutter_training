import '../../../model/login/login_request.dart';

abstract class LoginUseCase{
  Future<String?> login(LoginRequest request);
}