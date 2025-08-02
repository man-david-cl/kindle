import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/project_storage.dart';
import 'export_screen.dart';

class FormatterScreen extends StatefulWidget {
  final ProjectModel project;

  const FormatterScreen({Key? key, required this.project}) : super(key: key);

  @override
  _FormatterScreenState createState() => _FormatterScreenState();
}

class _FormatterScreenState extends State<FormatterScreen> {
  late TextEditingController _formatterController;

  @override
  void initState() {
    super.initState();
    _formatterController = TextEditingController(
      text: widget.project.paraphrasedContent.isNotEmpty
          ? widget.project.paraphrasedContent
          : widget.project.cleanedContent,
    );
  }

  void _markFormattingComplete() async {
    widget.project.formattedContent = _formatterController.text.trim();
    widget.project.isFormattingComplete = true;
    await ProjectStorage.saveProject(widget.project);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ExportScreen(project: widget.project),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arrange & Format')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Arrange & format the content as you like:'),
            const SizedBox(height: 10),
            Expanded(
              child: TextField(
                controller: _formatterController,
                maxLines: null,
                expands: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _markFormattingComplete,
              child: const Text('Mark Formatting Complete & Proceed to Export'),
            ),
          ],
        ),
      ),
    );
  }
}
