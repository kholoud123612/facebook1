import 'package:flutter/material.dart';
import '../widgets/facebook_app_bar.dart';
import '../widgets/facebook_navigation_bar.dart';
import '../widgets/create_post.dart';
import '../widgets/stories_section.dart';
import '../widgets/post_card.dart';
import '../widgets/post_actions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(12),
              child: FacebookAppBar(),
            ),
            const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                 child: FacebookNavigationBar(),
              ),
            Expanded(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const CreatePost(),
                    const Divider(height: 8),
                    const StoriesSection(),
                    const Divider(height: 8),
                    const PostCard(
                      profileImage: 'assets/images/profile2_route.png',
                      name: 'Route',
                      time: '8h',
                      postText: '',
                      postImage: 'assets/images/route_logo.png',
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: PostActions(),
                    ),
                    const SizedBox(height: 100,)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}