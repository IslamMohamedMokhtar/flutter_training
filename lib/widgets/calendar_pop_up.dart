import 'package:flutter/material.dart';

Future<void> showCalendarPopup({
  required BuildContext context,
  required Function(DateTime) onDateSelected,
}) async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: Colors.blue, // header background
            onPrimary: Colors.white, // header text color
            onSurface: Colors.black, // body text color
          ),
        ),
        child: child!,
      );
    },
  );

  if (picked != null) {
    onDateSelected(picked);
  }
}
