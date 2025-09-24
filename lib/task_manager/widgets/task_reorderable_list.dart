import 'package:flutter/material.dart';
import 'package:ui_challenges/task_manager/widgets/dismissible_task_card.dart';
import 'package:ui_challenges/task_manager/widgets/task_model.dart';

class TaskReorderableList extends StatelessWidget {
  final List<Task> tasks;
  final Function(int, int) onReorder;
  final Future<bool?> Function(int) onConfirmDelete;
  final Function(int) onToggleCompletion;

  const TaskReorderableList({
    super.key,
    required this.tasks,
    required this.onReorder,
    required this.onConfirmDelete,
    required this.onToggleCompletion,
  });

  @override
  Widget build(BuildContext context) {
    return ReorderableListView(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      buildDefaultDragHandles: false,
      onReorder: onReorder,
      children: [
        for (int index = 0; index < tasks.length; index++)
          DismissibleTaskCard(
            key: ValueKey(tasks[index].id),
            task: tasks[index],
            index: index,
            onConfirmDelete: () => onConfirmDelete(index),
            onToggleCompletion: () => onToggleCompletion(index),
          ),
      ],
    );
  }
}
