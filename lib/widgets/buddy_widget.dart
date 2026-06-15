import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class BuddyWidget extends StatelessWidget {
  const BuddyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<StoryProvider>(context);

    return Column(
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),

          child: Image.asset(
            provider.answeredCorrectly
                ? "assets/images/happy_robot.jpg"
                : "assets/images/robot.jpg",

            key: ValueKey(provider.answeredCorrectly),
            height: 180,
            width:200 ,
            fit: BoxFit.contain,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          provider.answeredCorrectly
              ? "Pip is Happy!"
              : "Meet Pip",

          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          provider.answeredCorrectly
              ? "You helped Pip find his gear!"
              : "Your AI Story Buddy",

          style: TextStyle(
            fontSize: 17,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}