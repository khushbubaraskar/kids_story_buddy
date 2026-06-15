import 'package:flutter/material.dart';
import '../widgets/buddy_widget.dart';
import '../widgets/story_card.dart';
import '../widgets/read_button.dart';
import '../widgets/quiz_card.dart';
import '../widgets/success_widget.dart';
import '../widgets/wrong_answer_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.indigo,
        // centerTitle: true,

        title: const Text(
          "Kids Story Buddy",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
            ),
          )
        ],
      ),

      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.indigo,
      //   onPressed: () {},
      //   child: const Icon(Icons.refresh),
      // ),



      backgroundColor: Colors.white,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),

          child: Column(
            children: const [

              BuddyWidget(),

              SizedBox(height: 25),

              StoryCard(),

              SizedBox(height: 25),

              ReadButton(),

              SizedBox(height: 30),

              QuizCard(),

              SizedBox(height: 30),

              WrongAnswerWidget(),

              SizedBox(height: 20),

              SuccessWidget(),

            ],
          ),
        ),
      ),
    );
  }
}