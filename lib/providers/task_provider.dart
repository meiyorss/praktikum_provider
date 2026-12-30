import 'package:flutter/foundation.dart';
import 'package:praktikum_provider_tugas/models/task.dart';
import 'package:praktikum_provider_tugas/repositories/task_repository.dart';

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repository = TaskRepository();

  List<Task> _tasks = [];
  bool _isLoading = false;
  bool _isSyncing = false;

  List<Task> get tasks => List.unmodifiable(_tasks);
  bool get isLoading => _isLoading;
  bool get isSyncing => _isSyncing;

  int get completedCount => _tasks.where((t) => t.isDone).length;
  int get pendingCount => _tasks.where((t) => !t.isDone).length;
  int get unsyncedCount => _tasks.where((t) => !t.isSynced).length;

  Future<void> loadTasks() async {
    _isLoading = true;
    notifyListeners();

    _tasks = await _repository.getAllTasks();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final newTask = Task(
      title: trimmed,
      isDone: false,
      updatedAt: DateTime.now().toIso8601String(),
      isSynced: false,
    );

    await _repository.insertTask(newTask);
    await loadTasks();
  }

  Future<void> toggleTask(Task task) async {
    if (task.id == null) return;

    final updated = task.copyWith(
      isDone: !task.isDone,
      updatedAt: DateTime.now().toIso8601String(),
      isSynced: false,
    );

    await _repository.updateTask(updated);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _repository.deleteTask(id);
    await loadTasks();
  }

  Future<void> syncTasks() async {
    if (_isSyncing) return;

    _isSyncing = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    for (final task in _tasks) {
      if (task.id != null && !task.isSynced) {
        await _repository.markAsSynced(task.id!);
      }
    }

    await loadTasks();

    _isSyncing = false;
    notifyListeners();
  }
}