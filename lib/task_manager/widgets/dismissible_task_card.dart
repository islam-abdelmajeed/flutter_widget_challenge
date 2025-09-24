import 'package:flutter/material.dart';
import 'package:ui_challenges/task_manager/widgets/dismiss_background.dart';
import 'package:ui_challenges/task_manager/widgets/task_model.dart';
import 'package:ui_challenges/task_manager/widgets/task_card.dart';

class DismissibleTaskCard extends StatelessWidget {
  final Task task;
  final int index;
  final Future<bool?> Function() onConfirmDelete;
  final VoidCallback onToggleCompletion;

  const DismissibleTaskCard({super.key, required this.task, required this.index, required this.onConfirmDelete, required this.onToggleCompletion});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: key!,
      direction: DismissDirection.endToStart,
      confirmDismiss: (DismissDirection direction) => onConfirmDelete(),
      background: const DismissBackground(),
      child: TaskCard(task: task, index: index, onToggleCompletion: onToggleCompletion),
    );
  }
}
