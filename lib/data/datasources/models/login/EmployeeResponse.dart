import 'package:training_flutter/data/datasources/models/login/login_employee_response.dart';
import '../BaseResponseModel.dart';

class LoginRequestResponse extends BaseResponseModel<LoginResponse> {
  LoginRequestResponse(super.result);

  factory LoginRequestResponse.fromJson(Map<String, dynamic> json) {
    return LoginRequestResponse(
      LoginResponse.fromJson(json['Results']),
    );
  }
}
