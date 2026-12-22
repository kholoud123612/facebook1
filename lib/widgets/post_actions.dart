import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class PostActions extends StatelessWidget {
  const PostActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Icon(
            Icons.favorite_border,
            color: AppColors.black,
            size: 24,
          ),
          const SizedBox(width: 20),
          SizedBox(
            width: 24,
            height: 24,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Icon(
                  Icons.mode_comment_outlined,
                  color: Colors.black,
                  size: 20,
                ),
                const Positioned(
                  top: 3,
                  child: Icon(
                    Icons.more_horiz,
                    color: Colors.black,
                    size: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          const Icon(
            Icons.share_outlined,
            color: AppColors.black,
            size: 18,
          ),
          const Spacer(),
          const Icon(
            Icons.bookmark_border,
            color: AppColors.black,
            size: 24,
          ),
        ],
      ),
    );
  }
}