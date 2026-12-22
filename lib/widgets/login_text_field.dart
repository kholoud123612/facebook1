 import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class LoginTextField extends StatelessWidget {
final String hintText;
final bool isPassword;
final bool isPasswordVisible;
final VoidCallback? onVisibilityPressed;

const LoginTextField({
super.key,
required this.hintText,
this.isPassword = false,
this.isPasswordVisible = false,
this.onVisibilityPressed,
});

@override
Widget build(BuildContext context) {
return TextField(
obscureText: isPassword && !isPasswordVisible,
decoration: InputDecoration(
hintText: hintText,
filled: true,
  hintStyle: const TextStyle(
    color: Color(0xFF90949C),
    fontSize: 15,
  ),
fillColor: const Color(0xFFEEF0FA),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(
      color: Color(0xFFB8BCC8),
      width: 1.5,
    ),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(
      color: Color(0xFFB8BCC8),
      width: 1.5,
    ),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(
      color: Color(0xFFB8BCC8),
      width: 1.5,
    ),
  ),
suffixIcon: isPassword
? IconButton(
onPressed: onVisibilityPressed,
icon: Icon(
isPasswordVisible
? Icons.visibility
    : Icons.visibility_off,
  color: const Color(0xFF90949C),
),
)
    : null,
),
);
}
}
