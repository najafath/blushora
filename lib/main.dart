import 'package:flutter/material.dart';
import 'signup_screen.dart';

void main() {
  runApp(const BlushoraApp());
}

class BlushoraApp extends StatelessWidget {
  const BlushoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blushora',
      home: const SignupScreen(),
    );
  }
}