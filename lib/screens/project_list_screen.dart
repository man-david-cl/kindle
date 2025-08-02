import 'package:flutter/material.dart';
import '../services/project_storage.dart';
import '../models/project_model.dart';
void _confirmDelete(ProjectModel project) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Confirm Deletion'),
      content: Text('Are you sure you want to delete this project? This action is irreversible.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            _deleteProject(project);
            Navigator.of(context).pop();
          },
          child: Text('Delete'),
        ),
      ],
    ),
  );
}

void _deleteProject(ProjectModel project) async {
  await ProjectStorage.deleteProject(project.id);
  setState(() {});
}


class ProjectListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Project List')),
      body: Center(child: Text('List of Projects')),
    );
  }
}