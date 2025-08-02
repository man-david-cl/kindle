import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/project_model.dart';
import '../services/project_storage.dart';
import 'auto_cleaner_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({Key? key}) : super(key: key);

  @override
  _InputScreenState createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController _controller = TextEditingController();

  void _saveRawContent() async {
    if (_controller.text.trim().isEmpty) return;

    final newProject = ProjectModel(
      id: const Uuid().v4(),
      rawContent: _controller.text.trim(),
    );

    await ProjectStorage.saveProject(newProject);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AutoCleanerScreen(project: newProject),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter Raw Content')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 10,
              decoration: const InputDecoration(
                hintText: 'Paste or type your raw content here...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveRawContent,
              child: const Text('Next: Clean Content'),
            ),
          ],
        ),
      ),
    );
  }
}
