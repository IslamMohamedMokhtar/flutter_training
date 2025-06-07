class LoginStateData {
  bool emailValid;
  bool passwordValid;
  bool isLoading;
  bool isNavigate;

  LoginStateData({required this.emailValid, required this.passwordValid, required this.isLoading, required this.isNavigate});
  LoginStateData copy({
    bool? emailValid,
    bool? passwordValid,
    bool? isLoading,
    bool? isNavigate,
  }) {
    return LoginStateData(
      emailValid: emailValid ?? this.emailValid,
      passwordValid: passwordValid ?? this.passwordValid,
      isLoading: isLoading ?? this.isLoading,
      isNavigate: isNavigate ?? this.isNavigate,
    );
  }

}