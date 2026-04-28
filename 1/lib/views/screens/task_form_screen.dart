import 'package:flutter/material.dart';

import '../../controller/task_controller.dart';

class TaskFormScreen extends StatelessWidget {
  const TaskFormScreen({super.key, required this.controller});

  final TaskController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller.titleController,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Tieu de cong viec',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () async {
                final error = await controller.addTask();
                if (!context.mounted) return;
                if (error != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)),
                  );
                  return;
                }
                Navigator.of(context).pop();
              },
              icon: const Icon(Icons.save),
              label: const Text('Luu cong viec'),
            ),
          ),
        ],
      ),
    );
  }
}
