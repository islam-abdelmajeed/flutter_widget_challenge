import 'package:flutter/material.dart';

class TaskCompletionButton extends StatelessWidget {
  final bool isCompleted;
  final VoidCallback onPressed;

  const TaskCompletionButton({
    super.key,
    required this.isCompleted,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        isCompleted ? Icons.check_box : Icons.check_box_outline_blank,
        color: isCompleted ? Colors.green : null,
      ),
    );
  }
}
