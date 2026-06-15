import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';
import 'option_button.dart';

class QuizCard extends StatelessWidget {
  const QuizCard({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<StoryProvider>(context);

    if (!provider.showQuiz) {
      return SizedBox();
    }

    return Card(

      elevation: 10,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),

      child: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "Quiz Time!",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),

            SizedBox(height: 10),

            Text(
              provider.quiz.question,

              style: TextStyle(
                fontSize: 20,
              ),
            ),

            SizedBox(height: 25),

            ...provider.quiz.options.map(

                  (option) => Padding(

                padding: const EdgeInsets.only(
                  bottom: 12,
                ),

                child: OptionButton(
                  option: option,
                ),
              ),

            ),
          ],
        ),
      ),
    );
  }
}
