import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
void main() {
  runApp(const FacebookApp());
}

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Facebook',
      home: const SplashScreen(),
    );
  }
}