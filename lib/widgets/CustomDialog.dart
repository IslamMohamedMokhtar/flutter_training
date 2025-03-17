import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:training_flutter/widgets/Dropdown.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Reassign team",
              style: TextStyle(
                color: Color(0xFF333333),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.only(bottom: 12), // Add bottom padding
              child: Text(
                "Employees in the deleted team will be assigned to another one, please select a team to add them to.",
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontWeight: FontWeight.normal,
                  fontSize: 14,
                ),
              ),
            ),
            Padding(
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

            Padding(
              padding: EdgeInsets.only(bottom: 12, left: 5),
              child: Text(
                " select a team",
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                ),
              ),
            ),
            Dropdown(items: [
              "1",
              "2"
            ])

          ],
        ),
      ),
    );
  }
}
