import 'package:flutter/material.dart';
import '../models/report.dart';
import '../services/report_service.dart';

class ReportProvider with ChangeNotifier {
  final ReportService _reportService = ReportService();
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  Future<bool> submitReport(String subject, String description, bool isAnonymous) async {
    _isLoading = true;
    notifyListeners();

    final report = Report(
      subject: subject,
      description: description,
      isAnonymous: isAnonymous,
    );

    final success = await _reportService.submitReport(report);
    
    _isLoading = false;
    notifyListeners();
    return success;
  }
}
