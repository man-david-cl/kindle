import 'package:flutter/material.dart';
import 'services/project_storage.dart';
import 'screens/project_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive storage
  await projectstorage.initHive();

  // Auto-clean expired projects (older than 7 days)
  await ProjectStorage.cleanExpiredProjects();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KDP Arranger',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ProjectListScreen(),
    );
  }
}
