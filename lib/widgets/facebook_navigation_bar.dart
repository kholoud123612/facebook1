import 'package:flutter/material.dart';
import '../colors/app_colors.dart';

class FacebookNavigationBar extends StatefulWidget {
  const FacebookNavigationBar({super.key});

  @override
  State<FacebookNavigationBar> createState() =>
      _FacebookNavigationBarState();
}

class _FacebookNavigationBarState extends State<FacebookNavigationBar> {
  int selectedIndex = 0;

  final List<IconData> icons = [
    Icons.home,
    Icons.ondemand_video,
    Icons.storefront_outlined,
    Icons.account_circle_outlined,
    Icons.notifications_none,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth / 6;

        return SizedBox(
          height: 52,
          child: Stack(
            children: [
              Row(
                children: [
                  ...List.generate(icons.length, (index) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Center(
                          child: Icon(
                            icons[index],
                            color: selectedIndex == index
                                ? AppColors.primaryBlue
                                : AppColors.grey,
                            size: 36,
                          ),
                        ),
                      ),
                    );
                  }),
                  Expanded(
                    child: const Center(
                      child: CircleAvatar(
                        radius: 16,
                        backgroundImage:
                        AssetImage('assets/images/profile.png'),
                      ),
                    ),
                  ),
                ],
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 1,
                  color: Colors.black,
                ),
              ),

              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                bottom: 0,
                left: itemWidth * selectedIndex,
                width: itemWidth,
                child: Container(
                  height: 3,
                  color: AppColors.primaryBlue,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}