import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/Dropdown.dart';
import 'package:training_flutter/widgets/GradientButton.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Reassign team",
              style: TextStyle(
                color: Color(0xFF333333),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Divider(),
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                "Employees in the deleted team will be assigned to another one, please select a team to add them to.",
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                "If the selected team has a customized policy, employees will be assigned to its policy except for employees with a custom policy",
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(bottom: 12, left: 5),
              child: Text(
                "Select a team",
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: Dropdown(items: ["1", "2"]),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: _outlineButton(() {
                    Navigator.of(context).pop();
                  }),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GradientButton(
                    text: "Save",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _outlineButton(VoidCallback onPressed) {
    return SizedBox(
      height: 45,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.grey),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text("Cancel"),
      ),
    );
  }
}
