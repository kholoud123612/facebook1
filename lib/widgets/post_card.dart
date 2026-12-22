import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String profileImage;
  final String name;
  final String time;
  final String postText;
  final String postImage;

  const PostCard({
    super.key,
    required this.profileImage,
    required this.name,
    required this.time,
    required this.postText,
    required this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26.5,
                backgroundImage: AssetImage(profileImage),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          time,
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.public,
                          size: 13,
                          color: Colors.grey,
                        ),
                      ],
                    ),

                  ],
                ),
              ),

              const Icon(
                  Icons.more_horiz,
              size: 28,
              color: Colors.black,),
              const SizedBox(width: 10),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(postText),
        ),

        const SizedBox(height: 10),

        Image.asset(
          postImage,
          width: 393,
          height: 200,
          fit: BoxFit.contain,
        ),
      ],
    );
  }
}