class LoginStateData {
  bool emailValid;
  bool passwordValid;
  bool isLoading;

  LoginStateData({required this.emailValid, required this.passwordValid, required this.isLoading});
  LoginStateData copy({
    bool? emailValid,
    bool? passwordValid,
    bool? isLoading,
  }) {
    return LoginStateData(
      emailValid: emailValid ?? this.emailValid,
      passwordValid: passwordValid ?? this.passwordValid,
      isLoading: isLoading ?? this.isLoading,
    );
  }

}