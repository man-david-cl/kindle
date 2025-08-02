import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/export_service.dart';

class ExportScreen extends StatelessWidget {
  final ProjectModel project;

  const ExportScreen({Key? key, required this.project}) : super(key: key);

  void _exportAsPDF(BuildContext context) {
    ExportService.exportToPDF(project.formattedContent);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exported as PDF!')),
    );
  }

  void _exportAsWord(BuildContext context) {
    ExportService.exportToWord(project.formattedContent);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Exported as Word Document!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!project.isFormattingComplete) {
      return Scaffold(
        appBar: AppBar(title: const Text('Export')),
        body: const Center(
          child: Text('Please complete formatting before exporting.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Export Options')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => _exportAsPDF(context),
              child: const Text('Export as PDF'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _exportAsWord(context),
              child: const Text('Export as Word'),
            ),
          ],
        ),
      ),
    );
  }
}
