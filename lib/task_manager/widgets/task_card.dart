import 'package:flutter/material.dart';
import 'package:ui_challenges/task_manager/widgets/task_model.dart';
import 'package:ui_challenges/task_manager/widgets/task_completion_button.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onToggleCompletion;

  const TaskCard({super.key, required this.task, required this.index, required this.onToggleCompletion});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: ReorderableDragStartListener(index: index, child: const Icon(Icons.drag_handle)),
        title: Text(task.title, style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none)),
        trailing: TaskCompletionButton(isCompleted: task.isCompleted, onPressed: onToggleCompletion),
      ),
    );
  }
}
