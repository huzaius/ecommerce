import 'package:flutter/material.dart';

ThemeData lightMode() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.grey,
      brightness: Brightness.light,
      surface: Colors.grey.shade300,
      primary: Colors.grey.shade200,
      secondary: Colors.grey.shade100,
      inversePrimary: Colors.grey.shade900,
      
    ),
    
    useMaterial3: true,
  );
}
