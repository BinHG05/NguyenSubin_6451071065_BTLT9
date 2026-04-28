import 'package:flutter/material.dart';

import '../models/task_item.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskItem task;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final createdAt = task.createdAt == null
        ? 'Dang dong bo...'
        : task.createdAt.toString().substring(0, 16);

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        child: CheckboxListTile(
          value: task.isDone,
          onChanged: onToggle,
          secondary: IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              decoration: task.isDone ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text('Tao luc: $createdAt'),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      ),
    );
  }
}
