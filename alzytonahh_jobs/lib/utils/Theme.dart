import 'package:flutter/material.dart';

const mainColor = Color(0xFF1C6758);

final appTheme = ThemeData(
  primaryColor: mainColor,
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(
    backgroundColor: mainColor,
    iconTheme: IconThemeData(color: Colors.white),
    foregroundColor: Colors.white,
  ),
  inputDecorationTheme: InputDecorationTheme(
    labelStyle: TextStyle(color: Colors.grey),
    floatingLabelStyle: TextStyle(color: Colors.grey),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor, width: 2),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: mainColor),
      foregroundColor: mainColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      textStyle: TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: mainColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
  ),
  cardTheme: CardThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: BorderSide(color: mainColor),
    ),
    elevation: 2,
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: mainColor,
    selectionColor: mainColor.withOpacity(0.3),
    selectionHandleColor: mainColor,
  ),
);

final appDarkTheme = ThemeData.dark().copyWith(
  primaryColor: mainColor,
  scaffoldBackgroundColor: Color(0xFF222831),
  appBarTheme: AppBarTheme(
    backgroundColor: mainColor,
    iconTheme: IconThemeData(color: Colors.white),
    foregroundColor: Colors.white,
  ),
  inputDecorationTheme: InputDecorationTheme(
    labelStyle: TextStyle(color: Colors.grey),
    floatingLabelStyle: TextStyle(color: Colors.grey),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor, width: 2),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: mainColor),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.redAccent),
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: mainColor),
      foregroundColor: mainColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      textStyle: TextStyle(fontWeight: FontWeight.bold),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: mainColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
  ),
  cardTheme: CardThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: BorderSide(color: mainColor),
    ),
    elevation: 2,
  ),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: mainColor,
    selectionColor: mainColor.withOpacity(0.3),
    selectionHandleColor: mainColor,
  ),
);
