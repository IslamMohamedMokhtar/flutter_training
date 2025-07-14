import 'package:flutter/material.dart';

class AppThemes {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.blue,
    textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.black)),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(
          const TextStyle(color: Colors.black),
        ),
        backgroundColor: WidgetStateProperty.all<Color>(Colors.black),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    primaryColor: Colors.blueGrey,
    textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.white)),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all(
          const TextStyle(color: Colors.white),
        ),
        backgroundColor: WidgetStateProperty.all<Color>(Colors.red),
      ),
    ),
  );
}
