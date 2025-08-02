import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/project_storage.dart';
import 'paraphrasing_screen.dart';

class AutoCleanerScreen extends StatefulWidget {
  final ProjectModel project;

  const AutoCleanerScreen({Key? key, required this.project}) : super(key: key);

  @override
  _AutoCleanerScreenState createState() => _AutoCleanerScreenState();
}

class _AutoCleanerScreenState extends State<AutoCleanerScreen> {
  late String _cleanedContent;

  @override
  void initState() {
    super.initState();
    _cleanContent();
  }

  void _cleanContent() {
    // Remove unwanted AI markers like ***, ###
    _cleanedContent = widget.project.rawContent
        .replaceAll(RegExp(r'(\*\*\*|###)'), '')
        .trim();

    widget.project.cleanedContent = _cleanedContent;
    ProjectStorage.saveProject(widget.project);
  }

  void _proceedToParaphrasing() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ParaphrasingScreen(project: widget.project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auto-Cleaner')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Cleaned Content:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Text(_cleanedContent),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _proceedToParaphrasing,
              child: const Text('Next Step: Paraphrase'),
            ),
          ],
        ),
      ),
    );
  }
}
