import 'package:flutter/material.dart';
import 'story_item.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 195,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Expanded(
            child: StoryItem(
              image: 'assets/images/profile.png',
              name: 'Create a Story',
              isMyStory: true,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: StoryItem(
                image: 'assets/images/story2.png',
                name: '',
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: StoryItem(
                image: 'assets/images/story3.png',
                name: '',
              ),
            ),
          ),
        ],
      ),
    );
  }
}