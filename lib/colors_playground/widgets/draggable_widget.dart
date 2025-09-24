import 'package:flutter/material.dart';

class DraggableWidget extends StatelessWidget {
  const DraggableWidget({super.key, required this.data, required this.color});
  final String data;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Draggable(
      data: data,
      feedback: CircleAvatar(radius: 35, backgroundColor: color),
      childWhenDragging: CircleAvatar(
        radius: 30,
        backgroundColor: color.withValues(alpha: 0.5),
      ),
      child: CircleAvatar(radius: 30, backgroundColor: color),
    );
  }
}
