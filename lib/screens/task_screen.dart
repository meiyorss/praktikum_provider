import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:praktikum_provider_tugas/providers/task_provider.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submitTask() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    await context.read<TaskProvider>().addTask(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas Mahasiswa'),
        actions: [
          Consumer<TaskProvider>(
            builder: (context, provider, _) {
              return TextButton.icon(
                onPressed: provider.isSyncing
                    ? null
                    : () async {
                        await provider.syncTasks();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Sinkronisasi selesai'),
                          ),
                        );
                      },
                icon: provider.isSyncing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync),
                label: Text(
                  provider.isSyncing ? 'Sync...' : 'Sinkronkan',
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tulis tugas baru...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _submitTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submitTask,
                  child: const Text('Tambah'),
                ),
              ],
            ),
          ),
          Consumer<TaskProvider>(
            builder: (context, provider, _) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 4,
                  children: [
                    Text('Selesai: ${provider.completedCount}'),
                    Text('Belum selesai: ${provider.pendingCount}'),
                    Text('Belum tersinkron: ${provider.unsyncedCount}'),
                  ],
                ),
              );
            },
          ),
          const Divider(),
          Expanded(
            child: Consumer<TaskProvider>(
              builder: (context, provider, _) {
                if (provider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final tasks = provider.tasks;
                if (tasks.isEmpty) {
                  return const Center(
                    child: Text('Belum ada tugas di SQLite.'),
                  );
                }

                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return ListTile(
                      leading: Checkbox(
                        value: task.isDone,
                        onChanged: (_) => provider.toggleTask(task),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration: task.isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(
                            task.isSynced ? Icons.cloud_done : Icons.cloud_off,
                            size: 16,
                            color: task.isSynced ? Colors.green : Colors.orange,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            task.isSynced ? 'Tersinkron' : 'Belum tersinkron',
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () {
                          if (task.id != null) {
                            provider.deleteTask(task.id!);
                          }
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}