import 'package:flutter/material.dart';

class AppTheme {
  static const MaterialColor primarySwatch = MaterialColor(0xFF5170ff, {
    50: Color(0xFFE3E7FF),
    100: Color(0xFFB9C4FF),
    200: Color(0xFF8A9EFF),
    300: Color(0xFF5C77FF),
    400: Color(0xFF3756FF),
    500: Color(0xFF1540FF),
    600: Color(0xFF1338E6),
    700: Color(0xFF102EBF),
    800: Color(0xFF0D2699),
    900: Color(0xFF08186E),
  });
  
  static ThemeData lightTheme = ThemeData(
    primaryColor: primarySwatch[500],
    primaryColorLight: primarySwatch[200],
    primaryColorDark: primarySwatch[700],

    
    cardColor: Color(0xFFEEEEEE),
    textTheme: const TextTheme(
      labelMedium: TextStyle(fontSize:16, color: Colors.grey),
      
      bodyMedium: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),

       headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color : Colors.black),
      headlineSmall: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color : Colors.black),
      bodySmall: TextStyle(fontSize: 14, color: Colors.grey),
    labelSmall: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color : Colors.black),
     

    ),
  );
}
