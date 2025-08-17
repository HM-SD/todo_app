import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blueAccent,
  colorScheme: ColorScheme.light(
    primary: Colors.blueAccent,
    secondary: Colors.pinkAccent,
  ),
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'Poppins',
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.deepPurple,
  colorScheme: ColorScheme.dark(
    primary: Colors.deepPurple,
    secondary: Colors.tealAccent,
  ),
  scaffoldBackgroundColor: Colors.black,
  fontFamily: 'Poppins',
);
