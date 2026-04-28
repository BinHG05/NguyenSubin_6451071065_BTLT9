import 'package:flutter/material.dart';

import '../../controller/task_controller.dart';
import '../../models/task_item.dart';
import '../../widgets/student_banner.dart';
import '../../widgets/task_tile.dart';
import 'task_form_screen.dart';

class TaskHomeScreen extends StatefulWidget {
  const TaskHomeScreen({super.key});

  @override
  State<TaskHomeScreen> createState() => _TaskHomeScreenState();
}

class _TaskHomeScreenState extends State<TaskHomeScreen> {
  final TaskController _controller = TaskController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openAddTaskSheet() {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => TaskFormScreen(controller: _controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bai 1 - To-do List Firestore')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTaskSheet,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const StudentBanner(),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<List<TaskItem>>(
                stream: _controller.watchTasks().cast<List<TaskItem>>(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Khong the tai danh sach cong viec.'),
                    );
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final tasks = snapshot.data ?? const <TaskItem>[];
                  if (tasks.isEmpty) {
                    return const Center(
                      child: Text('Chua co cong viec nao. Hay them moi.'),
                    );
                  }

                  return ListView.separated(
                    itemCount: tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskTile(
                        task: task,
                        onToggle: (_) => _controller.toggleTask(
                          id: task.id,
                          currentValue: task.isDone,
                        ),
                        onDelete: () => _controller.deleteTask(task.id),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
