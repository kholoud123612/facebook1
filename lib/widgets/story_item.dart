import 'package:flutter/material.dart';

class StoryItem extends StatelessWidget {
  final String image;
  final String name;
  final bool isMyStory;

  const StoryItem({
    super.key,
    required this.image,
    required this.name,
    this.isMyStory = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Container(
        height: 195,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            Positioned(
              top: 8,
              left: 0,
              right: 0,
              bottom: isMyStory ? 65 : 0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            if (isMyStory) ...[
              Positioned(
                bottom: 57,
                left: 12,
                right: 12,
                child: Center(
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                ),
              ),

              const Positioned(
                bottom: 12,
                left: 0,
                right: 0,
                child: Text(
                  'Create a\nStory',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}