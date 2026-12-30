import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:praktikum_provider_tugas/providers/task_provider.dart';
import 'package:praktikum_provider_tugas/screens/task_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => TaskProvider()..loadTasks(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Daftar Tugas Mahasiswa',
        theme: ThemeData(
          colorSchemeSeed: Colors.indigo,
          useMaterial3: true,
        ),
        home: const TaskScreen(),
      ),
    );
  }
}