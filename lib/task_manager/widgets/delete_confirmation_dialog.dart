import 'package:flutter/material.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String taskTitle;
  final VoidCallback onDelete;

  const DeleteConfirmationDialog({
    super.key,
    required this.taskTitle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Confirm Delete'),
      content: Text('Are you sure you want to delete $taskTitle?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: onDelete,
          child: const Text('Delete'),
        ),
      ],
    );
  }
}