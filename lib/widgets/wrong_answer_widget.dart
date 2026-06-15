import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class WrongAnswerWidget extends StatelessWidget {
  const WrongAnswerWidget({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<StoryProvider>(context);

    if (!provider.answeredWrong) {
      return const SizedBox();
    }

    return Column(
      children: [

        const SizedBox(height: 20),

        const Text(
          "😕 Oops!",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),

        const SizedBox(height: 10),

        const Text(
          "That's not correct.\nTry again!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      ],
    );
  }
}