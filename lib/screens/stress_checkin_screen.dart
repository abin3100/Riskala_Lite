import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/stress_test_provider.dart';
import '../utils/theme.dart';
import '../widgets/custom_button.dart';

class StressCheckinScreen extends StatefulWidget {
  const StressCheckinScreen({super.key});

  @override
  State<StressCheckinScreen> createState() => _StressCheckinScreenState();
}

class _StressCheckinScreenState extends State<StressCheckinScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StressTestProvider>(context, listen: false).loadQuestions();
    });
  }

  void _submitTest() async {
    final provider = Provider.of<StressTestProvider>(context, listen: false);
    final success = await provider.submitTest();
    if (!mounted) return;

    if (success) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Terima Kasih'),
          content: const Text('Hasil check-in Anda telah disimpan.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to Home
              },
              child: const Text('Tutup'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal menyimpan hasil. Coba lagi.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        title: const Text('Stress Check-in'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<StressTestProvider>(
        builder: (context, provider, child) {
          if (provider.questions.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final progress = (provider.currentQuestionIndex) / provider.questions.length;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress Bar
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: Colors.grey[300],
                  valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryGradientStart),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 20),
                Text(
                  'Pertanyaan ${provider.currentQuestionIndex + 1} dari ${provider.questions.length}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppTheme.secondaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                if (!provider.isCompleted) ...[
                  Text(
                    provider.currentQuestion?.question ?? '',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryText,
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text('1 = Sangat Jarang, 5 = Sangat Sering', style: TextStyle(color: AppTheme.secondaryText)),
                  const SizedBox(height: 20),
                  // Answers 1-5
                  ...List.generate(5, (index) {
                    final score = index + 1;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: InkWell(
                        onTap: () {
                          provider.answerCurrentQuestion(score);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          decoration: BoxDecoration(
                            color: AppTheme.cardBackground,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              color: provider.answers[provider.currentQuestion?.id] == score
                                  ? AppTheme.primaryGradientStart
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              score.toString(),
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryText,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ] else ...[
                  const Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_outline, size: 80, color: AppTheme.primaryGradientStart),
                          SizedBox(height: 20),
                          Text(
                            'Selesai!',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryText,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Terima kasih telah menjawab.',
                            style: TextStyle(fontSize: 16, color: AppTheme.secondaryText),
                          ),
                        ],
                      ),
                    ),
                  ),
                  CustomButton(
                    text: 'Kirim Hasil',
                    isLoading: provider.isLoading,
                    onPressed: _submitTest,
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
