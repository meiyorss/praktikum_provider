import 'package:flutter/foundation.dart';
import 'package:praktikum_provider_tugas/models/task.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  int _nextId = 1;

  List<Task> get tasks => List.unmodifiable(_tasks);

  int get completedCount => _tasks.where((t) => t.isDone).length;

  int get pendingCount => _tasks.where((t) => !t.isDone).length;

  void addTask(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    _tasks.add(
      Task(
        id: _nextId++,
        title: trimmed,
        isDone: false,
      ),
    );
    notifyListeners();
  }

  void toggleTask(int id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final current = _tasks[index];
    _tasks[index] = current.copyWith(isDone: !current.isDone);
    notifyListeners();
  }

  void deleteTask(int id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}