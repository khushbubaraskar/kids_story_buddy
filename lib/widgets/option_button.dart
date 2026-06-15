import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class OptionButton extends StatelessWidget {

  final String option;

  const OptionButton({
    super.key,
    required this.option,
  });

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<StoryProvider>(
      context,
      listen: false,
    );

    return SizedBox(

      width: double.infinity,

      child: ElevatedButton(

        onPressed: () {

          provider.checkAnswer(option);

        },

        style: ElevatedButton.styleFrom(

          backgroundColor:

          provider.selectedOption == option

              ? option == provider.quiz.answer
              ? Colors.green
              : Colors.red

              : Colors.blueGrey.shade50,
        ),

        child: Text(

          option,

          style: TextStyle(
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}