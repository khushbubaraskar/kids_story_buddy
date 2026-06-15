import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class SuccessWidget extends StatelessWidget {
  const SuccessWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<StoryProvider>(context);

    if (!provider.answeredCorrectly) {
      return const SizedBox();
    }

    return Column(
      children: [

        Image.asset(
          "assets/images/happy_robot.jpg",
          height: 180,
          width: 200,
        ),

        const SizedBox(height: 20),

        const Text(
          "🥳 Great Job!",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "Pip found his blue gear!",
          style: TextStyle(
            fontSize: 18,
            color: Colors.black87,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          "⭐⭐⭐⭐⭐",
          style: TextStyle(
            fontSize: 22,
          ),
        ),
      ],
    );
  }
}