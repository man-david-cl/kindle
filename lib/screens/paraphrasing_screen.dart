import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/project_storage.dart';
import 'formatter_screen.dart';

class ParaphrasingScreen extends StatefulWidget {
  final ProjectModel project;

  const ParaphrasingScreen({Key? key, required this.project}) : super(key: key);

  @override
  _ParaphrasingScreenState createState() => _ParaphrasingScreenState();
}

class _ParaphrasingScreenState extends State<ParaphrasingScreen> {
  late TextEditingController _selectionController;
  String _paraphrased = '';

  @override
  void initState() {
    super.initState();
    _selectionController = TextEditingController();
  }

  // Mock paraphrasing (replace with real API later)
  String _paraphrase(String input) {
    return input.replaceAllMapped(
      RegExp(r'\b(\w{4,})\b'),
          (match) => '${match.group(0)}~', // Just an example change
    );
  }

  void _runParaphrasing() {
    final input = _selectionController.text.trim();
    if (input.isEmpty) return;

    setState(() {
      _paraphrased = _paraphrase(input);
    });

    final replaced = widget.project.cleanedContent.replaceFirst(input, _paraphrased);
    widget.project.paraphrasedContent = replaced;
    ProjectStorage.saveProject(widget.project);
  }

  void _goToFormatter() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormatterScreen(project: widget.project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fullText = widget.project.cleanedContent;

    return Scaffold(
      appBar: AppBar(title: const Text('Paraphrase Section')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Cleaned Content (select a section):'),
            const SizedBox(height: 10),
            Expanded(child: SingleChildScrollView(child: Text(fullText))),
            const SizedBox(height: 20),
            TextField(
              controller: _selectionController,
              decoration: const InputDecoration(
                hintText: 'Paste the section you want to paraphrase',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _runParaphrasing,
              child: const Text('Paraphrase Selection'),
            ),
            if (_paraphrased.isNotEmpty) ...[
              const SizedBox(height: 10),
              const Text('Paraphrased Output:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(_paraphrased),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _goToFormatter,
                child: const Text('Next: Format Content'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
