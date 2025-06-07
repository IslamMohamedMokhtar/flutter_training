import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class ValidatePassword extends LoginEvent {
  final String password;
  ValidatePassword(this.password);
}

class ValidateEmail extends LoginEvent {
  final String email;
  ValidateEmail(this.email);
}

class LoginButtonPressed extends LoginEvent {
  final String email;
  final String password;
  LoginButtonPressed({required this.email, required this.password});
}