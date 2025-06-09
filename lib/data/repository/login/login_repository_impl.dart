import 'package:training_flutter/model/login/login_request.dart';
import '../../../service/DioService.dart';
import '../../datasources/models/login/EmployeeResponse.dart';
import '../../datasources/models/login/login_employee_response.dart';
import 'login_repository.dart';

class LoginRepositoryImpl implements LoginRepository {
  final DioService _dioService;

  LoginRepositoryImpl(this._dioService);

  @override
  Future<String?> login(LoginRequest request) async {
    final loginResponse = await _dioService.post<LoginRequestResponse>(
      "token",
      request.toJson(),
      fromJson: (json) => LoginRequestResponse.fromJson(json),
    );

    if (loginResponse != null) {
      LoginResponse response = loginResponse.result;

      return response.token;
    }

    return null;
  }
}
