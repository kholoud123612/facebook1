import 'package:flutter/material.dart';
import 'login_screen.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/facebook-logo.png',
                width: 90,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 35),
            child: Column(
              children: [

                Image.asset(
                  'assets/images/meta_logo.png',
                  width: 100,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}