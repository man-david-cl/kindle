import 'package:flutter/material.dart';
//import '../services/project_storage.dart';
import '../models/project_model.dart';

class ProjectListScreen extends StatefulWidget {
  const ProjectListScreen({super.key});

  @override
  State<ProjectListScreen> createState() => _ProjectListScreenState();
}

class _ProjectListScreenState extends State<ProjectListScreen> {
  List<ProjectModel> _projects = [];

  Future<void> cleanExpiredProjects() async {
    final projects = await ProjectStorage.loadProjects();
    final now = DateTime.now();
    final updatedProjects = projects.where((p) {
      final ageInDays = now.difference(p.createdAt).inDays;
      return ageInDays <= 7;
    }).toList();

    if (updatedProjects.length != projects.length) {
      await ProjectStorage.saveProjects(updatedProjects);
      _loadProjects();
    }
  }

  @override
  void initState() {
    super.initState();
    cleanExpiredProjects(); // Call cleanup
    _loadProjects();
  }

  void _loadProjects() async {
    final projects = await ProjectStorage.loadProjects();
    setState(() {
      _projects = projects;
    });
  }

  void _confirmDelete(ProjectModel project) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: const Text(
          'Are you sure you want to delete this project? This action is irreversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              _deleteProject(project);
              Navigator.of(context).pop();
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _deleteProject(ProjectModel project) async {
    await ProjectStorage.deleteProject(project.id);
    _loadProjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Projects'),
      ),
      body: _projects.isEmpty
          ? const Center(child: Text('No active projects'))
          : ListView.builder(
        itemCount: _projects.length,
        itemBuilder: (context, index) {
          final project = _projects[index];
          return ListTile(
            title: Text('Project ID: ${project.id}'),
            subtitle: Text('Created: ${project.createdAt}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _confirmDelete(project),
            ),
          );
        },
      ),
    );
  }
}

class ProjectStorage {
  static Future<List<ProjectModel>> loadProjects() async {
    // TODO: Implement actual storage logic (e.g., SharedPreferences or file)
    return []; // Always return at least an empty list
  }

  static Future<void> saveProjects(List<ProjectModel> projects) async {
    // TODO: Implement actual save logic
  }

  static Future<void> deleteProject(String id) async {
    // TODO: Implement actual delete logic
  }
}
