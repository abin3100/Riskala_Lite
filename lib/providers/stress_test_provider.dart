import 'package:flutter/material.dart';
import '../models/stress_question.dart';
import '../services/stress_service.dart';

class StressTestProvider with ChangeNotifier {
  final StressService _stressService = StressService();
  
  List<StressQuestion> _questions = [];
  Map<int, int> _answers = {}; // questionId -> answer (1-5 scale)
  int _currentQuestionIndex = 0;
  bool _isLoading = false;
  bool _isCompleted = false;

  List<StressQuestion> get questions => _questions;
  int get currentQuestionIndex => _currentQuestionIndex;
  bool get isLoading => _isLoading;
  bool get isCompleted => _isCompleted;
  Map<int, int> get answers => _answers;

  StressQuestion? get currentQuestion {
    if (_questions.isEmpty || _currentQuestionIndex >= _questions.length) return null;
    return _questions[_currentQuestionIndex];
  }

  void loadQuestions() {
    _questions = _stressService.getQuestions();
    _answers = {};
    _currentQuestionIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }

  void answerCurrentQuestion(int score) {
    if (currentQuestion != null) {
      _answers[currentQuestion!.id] = score;
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _isCompleted = true;
      }
      notifyListeners();
    }
  }

  void previousQuestion() {
    if (_currentQuestionIndex > 0) {
      _currentQuestionIndex--;
      _isCompleted = false;
      notifyListeners();
    }
  }

  Future<bool> submitTest() async {
    _isLoading = true;
    notifyListeners();

    final success = await _stressService.submitAnswers(_answers);
    
    _isLoading = false;
    notifyListeners();
    return success;
  }
}
