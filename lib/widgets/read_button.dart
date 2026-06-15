import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';

class ReadButton extends StatelessWidget {
  const ReadButton({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<StoryProvider>(context);

    return SizedBox(

      width: double.infinity,

      height: 50,

      child: ElevatedButton(

        onPressed: provider.state == StoryState.speaking
            ? null
            : () {

          provider.readStory();

        },

        style: ElevatedButton.styleFrom(

          backgroundColor: Colors.indigo,

          foregroundColor: Colors.white,

          shape: RoundedRectangleBorder(

            borderRadius: BorderRadius.circular(20),

          ),
        ),

        child: Text(

          provider.state == StoryState.speaking
              ? "Reading..."
              : "Read Story",

          style: TextStyle(

            fontSize: 20,

            fontWeight: FontWeight.bold,

          ),
        ),
      ),
    );
  }
}