import 'package:flutter/material.dart';

ThemeData myTheme = ThemeData(
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFFFC1CC),
    iconTheme: IconThemeData(
      color: Colors.pinkAccent,
      size: 20,
    ), // affects AppBar & DrawerHeader
  ), // affects drawer icons
  iconTheme: const IconThemeData(color: Colors.pinkAccent, size: 20),
  fontFamily: 'Poppins',
  textTheme: TextTheme(
    bodyLarge: const TextStyle(fontSize: 40.0, fontWeight: FontWeight.bold),
    displayMedium: const TextStyle(
      fontSize: 25.0,
      fontWeight: FontWeight.bold,
      color: Color(0xFFF08080),
    ),
    displaySmall: const TextStyle(
      fontSize: 20.0,
      fontWeight: FontWeight.bold,
      color: Colors.pinkAccent,
    ),
    bodySmall: TextStyle(color: Colors.pink[400], fontSize: 13),
    bodyMedium: const TextStyle(
      fontSize: 14.0,
      fontWeight: FontWeight.bold,
      color: Color.fromARGB(255, 243, 94, 144),
    ),
  ),
);
