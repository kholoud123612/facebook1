import 'package:flutter/material.dart';

class FacebookLogo extends StatelessWidget {
  final double width;

  const FacebookLogo({
    super.key,
    this.width = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/facebook-logo.png',
      width: width,
    );
  }
}