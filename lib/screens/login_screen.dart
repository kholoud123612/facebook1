import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../colors/app_colors.dart';
import '../widgets/facebook_logo.dart';
import '../widgets/login_text_field.dart';
import '../widgets/login_buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 50),

              const FacebookLogo(width: 65),

              const SizedBox(height: 40),

              const LoginTextField(
                hintText: 'Mobile Number or Email Address',
              ),

              const SizedBox(height: 15),

              LoginTextField(
                hintText: 'Password',
                isPassword: true,
                isPasswordVisible: isPasswordVisible,
                onVisibilityPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              ),
              const SizedBox(height: 15),

              LoginButton(
                text: 'Login',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const HomeScreen(),
                    ),
                  );
                },
                backgroundColor: AppColors.primaryBlue,
                textColor: AppColors.white,
              ),
              const SizedBox(height: 15),

              TextButton(
                onPressed: () {},
                child: const Text(
                  'Forgotten Password?',
                  style: TextStyle(
                    color: const Color(0xFF90949C),
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Spacer(),
              const Spacer(),

              LoginButton(
                text: 'Create Account',
                onPressed: () {},
                backgroundColor: AppColors.white,
                textColor: AppColors.primaryBlue,
                borderColor: AppColors.primaryBlue,
              ),

              const SizedBox(height: 15),
              Image.asset(
                'assets/images/meta_logo.png',
                width: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}