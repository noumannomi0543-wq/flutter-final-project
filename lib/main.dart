import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/splash_screen.dart';
// Ye line SplashScreen ka error theek karegi

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luxeyline',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF178743),
        fontFamily: 'Roboto', // Aap yahan Google Fonts use kar sakte hain
      ),
      home: const SplashScreen(),
    );
  }
}
