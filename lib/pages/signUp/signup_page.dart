import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:training_flutter/pages/login/login_page.dart';
import 'package:image_picker/image_picker.dart';
import '../../widgets/CustomTextView.dart';
import '../../widgets/Dropdown.dart';
import '../../widgets/GradientButton.dart';
import '../../widgets/ProfilePictureWithCamera.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;

  File? _image;
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final List<String> listOfCountries = ["Egypt", "UAE", "USA"];
    final List<String> listOfTimeZone = ["(UTC+02:00) CAIRO", "etc", "as"];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close),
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
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ProfilePictureWithCamera(
                      onTap: () async {
                        final ImagePicker picker = ImagePicker();
                        final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                        setState(() { _image = image != null ? File(image.path) : null; });
                      },
                      imageFile: _image,
                    ),
                    _constructLabeledTextView(
                      controller: TextEditingController(),
                      labelText: "Company Name",
                      hint: "Enter your Company name",
                      onChange: print,
                    ),
                    _constructLabeledTextView(
                      controller: TextEditingController(),
                      labelText: "HR Name",
                      hint: "HR Name",
                      onChange: print,
                    ),
                    _constructLabeledTextView(
                      controller: TextEditingController(),
                      labelText: "Email",
                      hint: "Enter email",
                      onChange: print,
                    ),
                    _constructLabeledDropDown(
                      labelText: "Country",
                      listOfItems: listOfCountries,
                      selectedItem: listOfCountries.first,
                      hint: "Select country",
                      onChanged: (value) {},
                    ),
                    _constructLabeledDropDown(
                      labelText: "Select time zone",
                      listOfItems: listOfTimeZone,
                      selectedItem: listOfTimeZone.first,
                      hint: "(UTC+02:00) CAIRO",
                      onChanged: (value) {},
                    ),
                    _constructLabeledTextView(
                      controller: _passwordController,
                      labelText: "Password",
                      hint: "Enter password",
                      onChange: print,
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
                    _constructLabeledTextView(
                      controller: _confirmPasswordController,
                      labelText: "Confirm password",
                      hint: "Confirm password",
                      onChange: print,
                      isObscuredText: _isConfirmPasswordObscured,
                      suffixIcon: Icon(
                        _isConfirmPasswordObscured
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      suffixIconOnPressed: () {
                        setState(() {
                          _isConfirmPasswordObscured =
                              !_isConfirmPasswordObscured;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: GradientButton(text: "Sign Up", onPressed: () {}),
              ),
            ),
            _constructClickableText(),
          ],
        ),
      ),
    );
  }

  Widget _constructLabeledTextView({
    required String labelText,
    required String hint,
    required TextEditingController controller,
    ValueChanged<String>? onChange,
    Widget? suffixIcon,
    bool isObscuredText = false,
    VoidCallback? suffixIconOnPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: TextStyle(fontSize: 20, color: const Color(0xFF333333)),
          ),
          SizedBox(height: 8),
          CustomTextView(
            placeHolder: hint,
            borderColor: const Color(0xFFDDDDDD),
            hintColor: const Color(0x9F555555),
            textColor: const Color(0xFF555555),
            borderThickness: 1,
            maxLines: 2,
            controller: controller,
            onChanged: onChange,
            isObscuredText: isObscuredText,
            suffixIcon: suffixIcon,
            suffixIconOnPressed: suffixIconOnPressed,
          ),
        ],
      ),
    );
  }

  Widget _constructLabeledDropDown({
    required String labelText,
    required List<String> listOfItems,
    required final ValueChanged<String?> onChanged,
    String? selectedItem,
    required String hint,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: TextStyle(fontSize: 20, color: const Color(0xFF333333)),
          ),
          SizedBox(height: 8),
          Dropdown(
            items: listOfItems,
            initialValue: selectedItem,
            borderRadius: 6,
            borderColor: const Color(0xFFDDDDDD),
            focusedBorderColor: const Color(0xFFDDDDDD),
            enabledBorderColor: const Color(0xFFDDDDDD),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            textColor: const Color(0xFF555555),
            borderThickness: 1,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _constructClickableText() {
    return RichText(
      text: TextSpan(
        text: 'Already have an account? ',
        style: TextStyle(fontSize: 16, color: Colors.black),
        children: [
          TextSpan(
            text: 'Sign in',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  },
          ),
        ],
      ),
    );
  }
}
