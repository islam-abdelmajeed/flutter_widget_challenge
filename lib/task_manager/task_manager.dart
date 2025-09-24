import 'package:flutter/material.dart';
import 'package:ui_challenges/task_manager/widgets/task_model.dart';
import 'package:ui_challenges/task_manager/widgets/delete_confirmation_dialog.dart';
import 'package:ui_challenges/task_manager/widgets/task_reorderable_list.dart';

class InteractiveDismissibleLists extends StatefulWidget {
  const InteractiveDismissibleLists({super.key});

  @override
  State<InteractiveDismissibleLists> createState() => _InteractiveDismissibleListsState();
}

class _InteractiveDismissibleListsState extends State<InteractiveDismissibleLists> {
  List<Task> tasks = [
    Task(id: 1, title: 'Complete Flutter assignment'),
    Task(id: 2, title: 'Review Clean Architecture'),
    Task(id: 3, title: 'Practice widget catalog'),
  ];

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex -= 1;
      final Task task = tasks.removeAt(oldIndex);
      tasks.insert(newIndex, task);
    });
  }

  Future<bool?> _confirmDelete(int index) async {
    final deletedTask = tasks[index];
    return await showDialog<bool>(
      context: context,
      builder: (context) => DeleteConfirmationDialog(
        taskTitle: tasks[index].title,
        onDelete: () {
          setState(() {
            tasks.removeAt(index);
          });
          Navigator.of(context).pop(true);
          _showUndoSnackBar(index, deletedTask);
        },
      ),
    );
  }

  void _showUndoSnackBar(int index, Task deletedTask) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              tasks.insert(index, deletedTask);
            });
          },
        ),
        content: Text('${deletedTask.title} deleted'),
      ),
    );
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      tasks[index].isCompleted = !tasks[index].isCompleted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Manager"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TaskReorderableList(
              tasks: tasks,
              onReorder: _onReorder,
              onConfirmDelete: _confirmDelete,
              onToggleCompletion: _toggleTaskCompletion,
            ),
          ),
        ],
      ),
    );
  }
}
