import 'package:flutter/material.dart';

import '../services/task_service.dart';

class TaskController {
  TaskController({TaskService? service}) : _service = service ?? TaskService();

  final TaskService _service;
  final TextEditingController titleController = TextEditingController();

  Stream watchTasks() => _service.watchTasks();

  Future<String?> addTask() async {
    final title = titleController.text.trim();
    if (title.isEmpty) {
      return 'Vui long nhap tieu de cong viec.';
    }

    await _service.addTask(title);
    titleController.clear();
    return null;
  }

  Future<void> toggleTask({
    required String id,
    required bool currentValue,
  }) {
    return _service.updateTaskStatus(id: id, isDone: !currentValue);
  }

  Future<void> deleteTask(String id) {
    return _service.deleteTask(id);
  }

  void dispose() {
    titleController.dispose();
  }
}
