import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class StoryCard extends StatelessWidget {
  const StoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    

    final provider = Provider.of<StoryProvider>(context);

    return Card(
      surfaceTintColor:Colors.white,
      // shadowColor: Color(0xFF0C0D55),

      elevation: 10,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),

      child: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Text(
            //   "Story",
            //     style: const TextStyle(
            //       fontSize: 18,
            //       height: 1.8,
            //       color: Colors.black87,
            //     ),
            // ),

            // SizedBox(height: 15),

            Text(
              provider.storyText,

              style: TextStyle(
                fontSize: 20,
                height: 1.7,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}