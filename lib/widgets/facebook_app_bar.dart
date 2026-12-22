import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class FacebookAppBar extends StatelessWidget {
  const FacebookAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'Facebook',
          style: TextStyle(
            color: AppColors.primaryBlue,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const Spacer(),

        const CircleAvatar(
          radius: 11,
          backgroundColor: Colors.black,
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: 18,
          ),
        ),

        const SizedBox(width: 15),

        const Icon(
          Icons.search,
          size: 27,
          color: Colors.black,
        ),

        const SizedBox(width: 15),
        Container(
          width: 27,
          height: 27,
          decoration: const BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.bolt,
            color: Colors.white,
            size: 19,
          ),
        ),
      ],
    );
  }
}