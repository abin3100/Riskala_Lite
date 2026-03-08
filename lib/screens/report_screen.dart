import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/report_provider.dart';
import '../utils/theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  bool _isAnonymous = true;

  void _submitReport() async {
    final provider = Provider.of<ReportProvider>(context, listen: false);
    final subject = _subjectController.text.trim();
    final description = _descriptionController.text.trim();

    if (subject.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harap isi semua kolom.')),
      );
      return;
    }

    final success = await provider.submitReport(subject, description, _isAnonymous);
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Laporan berhasil dikirim.')),
      );
      _subjectController.clear();
      _descriptionController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal mengirim laporan. Coba lagi.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Lapor Situasi',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryText,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ruang aman untuk melaporkan kendala atau masalah lingkungan kerja. Laporan akan dijaga kerahasiaannya.',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.secondaryText,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 40),
            CustomTextField(
              hintText: 'Subjek / Judul Laporan',
              prefixIcon: Icons.title,
              controller: _subjectController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              hintText: 'Deskripsi Detail Masalah',
              prefixIcon: Icons.description_outlined,
              controller: _descriptionController,
              maxLines: 5,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Switch(
                  value: _isAnonymous,
                  onChanged: (val) {
                    setState(() {
                      _isAnonymous = val;
                    });
                  },
                  activeColor: AppTheme.primaryGradientStart,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Kirim secara anonim',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppTheme.primaryText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Consumer<ReportProvider>(
              builder: (context, provider, child) {
                return CustomButton(
                  text: 'Kirim Laporan',
                  isLoading: provider.isLoading,
                  onPressed: _submitReport,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
