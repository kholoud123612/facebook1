import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class CreatePost extends StatelessWidget {
  const CreatePost({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(
              'assets/images/profile.png',
            ),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Text(
              "What's in your Mind?",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.grey,
              ),
            ),
          ),

          const Icon(
            Icons.photo_library,
            color: AppColors.green,
            size: 28,
          ),
        ],
      ),
    );
  }
}