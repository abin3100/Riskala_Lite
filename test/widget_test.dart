import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:riskala_lite/main.dart';
import 'package:riskala_lite/providers/auth_provider.dart';
import 'package:riskala_lite/providers/stress_test_provider.dart';
import 'package:riskala_lite/providers/report_provider.dart';

void main() {
  testWidgets('RiskalaApp renders smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => StressTestProvider()),
          ChangeNotifierProvider(create: (_) => ReportProvider()),
        ],
        child: const RiskalaApp(),
      ),
    );

    // Verify that the Welcome Screen is rendered.
    expect(find.text('RISKALA Lite'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
