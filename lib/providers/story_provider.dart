import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../services/tts_service.dart';

enum StoryState {
  idle,
  loading,
  speaking,
  completed,
  success,
  error,
}

class StoryProvider extends ChangeNotifier {
  final TtsService ttsService = TtsService();

  StoryState state = StoryState.idle;

  bool showQuiz = false;
  bool answeredCorrectly = false;

  bool answeredWrong = false;

  String selectedOption = "";

  String storyText =
      "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods.";

  final QuizModel quiz = QuizModel.fromJson({
    "question": "What colour was Pip the Robot's lost gear?",
    "options": ["Red", "Green", "Blue", "Yellow"],
    "answer": "Blue"
  });

  StoryProvider() {
    initialize();
  }

  Future<void> initialize() async {
    await ttsService.initialize();

    ttsService.flutterTts.setCompletionHandler(() {
      state = StoryState.completed;
      showQuiz = true;
      notifyListeners();
    });
  }

  Future<void> readStory() async {
    try {
      state = StoryState.speaking;
      notifyListeners();

      await ttsService.speak(storyText);
    } catch (e) {
      state = StoryState.error;
      notifyListeners();
    }
  }

  void checkAnswer(String option) {

    selectedOption = option;

    if (option == quiz.answer) {

      answeredCorrectly = true;
      answeredWrong = false;
      state = StoryState.success;

    } else {

      answeredWrong = true;
      answeredCorrectly = false;

    }

    notifyListeners();
  }
}