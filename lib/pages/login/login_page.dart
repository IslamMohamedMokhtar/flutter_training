import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../widgets/CustomTextView.dart';
import '../../widgets/Dropdown.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> listOfCountries = ["Egypt", "UAE", "USA"];
    final List<String> listOfTimeZone = ["Egypt", "UAE", "USA"];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.close), onPressed: () {}),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _constructLabeledTextView(
              controller: TextEditingController(),
              labelText: "Company Name",
              hint: "Enter your Company name",
              onChange: (value) {
                print(value);
              },
            ),
            _constructLabeledTextView(
              controller: TextEditingController(),
              labelText: "HR Name",
              hint: "HR Name",
              onChange: (value) {
                print(value);
              },
            ),
            _constructLabeledTextView(
              controller: TextEditingController(),
              labelText: "Email",
              hint: "Enter email",
              onChange: (value) {
                print(value);
              },
            ),
            _constructLabeledDropDown(
              labelText: "country",
              listOfItems: listOfCountries,
              selectedItem: listOfCountries.first,
              hint: "Select country",
              onChanged: (value) {

              },
            ),
            _constructLabeledDropDown(
              labelText: "select time zone",
              listOfItems: listOfTimeZone,
              selectedItem: listOfTimeZone.first,
              hint: "(UTC+02:00) CAIRO",
              onChanged: (value) {

              },
            ),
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
}
