import '../models/stress_question.dart';

class StressService {
  // Mocking 10 questions for the check-in
  List<StressQuestion> getQuestions() {
    return [
      StressQuestion(id: 1, question: "Apakah Anda merasa lelah secara fisik hari ini?"),
      StressQuestion(id: 2, question: "Apakah Anda merasa sulit untuk berkonsentrasi pada pekerjaan?"),
      StressQuestion(id: 3, question: "Apakah Anda mudah merasa kesal atau marah akhir-akhir ini?"),
      StressQuestion(id: 4, question: "Apakah Anda mengalami kesulitan tidur?"),
      StressQuestion(id: 5, question: "Apakah Anda merasa cemas tentang target pekerjaan Anda?"),
      StressQuestion(id: 6, question: "Apakah Anda merasa kurang motivasi untuk bekerja?"),
      StressQuestion(id: 7, question: "Apakah Anda sering merasa terbebani dengan tugas-tugas?"),
      StressQuestion(id: 8, question: "Apakah Anda merasa kurang mendapat dukungan dari rekan kerja?"),
      StressQuestion(id: 9, question: "Apakah Anda merasa sulit untuk bersantai setelah bekerja?"),
      StressQuestion(id: 10, question: "Secara keseluruhan, seberapa tinggi tingkat stres Anda saat ini?"),
    ];
  }

  Future<bool> submitAnswers(Map<int, int> answers) async {
    // Mock API call to save answers
    await Future.delayed(const Duration(seconds: 1));
    return true; // Assume success
  }
}
