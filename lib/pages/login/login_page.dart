import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../blocs/login_scren/login_bloc.dart';
import '../../blocs/login_scren/login_event.dart';
import '../../blocs/login_scren/login_state.dart';
import '../../model/UserModel.dart';
import '../../widgets/CustomTextView.dart';
import '../../widgets/GradientButton.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isPasswordObscured = true;
  final userModel = UserModel("", "");
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.instance<LoginBloc>(),
      child: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    if (Platform.isAndroid) {
                      SystemNavigator.pop();
                    } else if (Platform.isIOS) {
                      exit(0);
                    }
                  }
                },
              ),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Image(
                          image: AssetImage("assets/images/dayOffIcon.png"),
                          height: 48,
                          width: 48,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Login to your account",
                          style: TextStyle(
                            color: Color(0xFF333333),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _constructLabeledTextView(
                          labelText: "Username",
                          hint: "john@company.com or +201012345678",
                          controller: _emailController,
                          onChange: (value) {
                            if (!state.stateData.emailValid) {
                              context.read<LoginBloc>().add(
                                ValidateEmail(userModel.email),
                              );
                            }
                            setState(() {
                              userModel.email = value;
                            });
                          },
                          onFocusLost: () {
                            context.read<LoginBloc>().add(
                              ValidateEmail(userModel.email),
                            );
                          },
                          errorMessage:
                              !state.stateData.emailValid ? "error" : null,
                        ),
                        const SizedBox(height: 16),
                        _constructLabeledTextView(
                          labelText: "password",
                          hint: "Enter password",
                          controller: _passwordController,
                          onChange: (value) {
                            if (!state.stateData.passwordValid) {
                              context.read<LoginBloc>().add(
                                ValidatePassword(userModel.password),
                              );
                            }
                            setState(() {
                              userModel.password = value;
                            });
                          },
                          onFocusLost: () {
                            context.read<LoginBloc>().add(
                              ValidatePassword(userModel.password),
                            );
                          },
                          errorMessage: !state.stateData.passwordValid ? "error" : null,
                          isObscuredText: _isPasswordObscured,
                          suffixIcon: Icon(
                            _isPasswordObscured
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                            suffixIconOnPressed: () {
                              setState(() {
                                _isPasswordObscured = !_isPasswordObscured;
                              });
                            },
                        ),
                        const SizedBox(height: 25),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child:
                              state.stateData.isLoading
                                  ? const CircularProgressIndicator(
                                    color: Color(0xFFFF5E5E),
                                  )
                                  : GradientButton(
                                    text: "Login",
                                    onPressed: () {
                                      context.read<LoginBloc>().add(
                                        LoginButtonPressed(
                                          email: userModel.email,
                                          password: userModel.password,
                                        ),
                                      );
                                    },
                                  ),
                        ),
                        const SizedBox(height: 16),
                        InkWell(
                          onTap: () {
                            print('Text clicked!');
                          },
                          child: const Text(
                            "Forgot password?",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF333333),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _constructLabeledTextView({
    required String labelText,
    required String hint,
    required TextEditingController controller,
    required ValueChanged<String> onChange,
    required VoidCallback onFocusLost,
    required String? errorMessage,
    bool isObscuredText = false,
    Widget? suffixIcon,
    VoidCallback? suffixIconOnPressed
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: const TextStyle(fontSize: 20, color: Color(0xFF333333)),
          ),
          const SizedBox(height: 8),
          CustomTextView(
            placeHolder: hint,
            borderColor: const Color(0xFFDDDDDD),
            hintColor: const Color(0x9F555555),
            textColor: const Color(0xFF555555),
            borderThickness: 1,
            maxLines: 2,
            controller: controller,
            onChanged: onChange,
            onFocusLost: onFocusLost,
            errorMessage: errorMessage,
            suffixIcon: suffixIcon,
            isObscuredText: isObscuredText,
            suffixIconOnPressed: suffixIconOnPressed,
          ),
        ],
      ),
    );
  }
}
