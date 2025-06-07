import 'package:equatable/equatable.dart';

import '../../model/login/login_state.dart';

class LoginState extends Equatable {
  final LoginStateData stateData;

  const LoginState(this.stateData);

  @override
  List<Object> get props => [stateData];
  LoginState copy({LoginStateData? stateData}) {
    return LoginState(stateData ?? this.stateData);
  }
}
