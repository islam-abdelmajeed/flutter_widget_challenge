import 'package:flutter/material.dart';

class DragBoxWidget extends StatefulWidget {
  const DragBoxWidget({super.key, required this.data, required this.color});
  final String data;
  final Color color;

  @override
  State<DragBoxWidget> createState() => _DragBoxWidgetState();
}

class _DragBoxWidgetState extends State<DragBoxWidget> {
  bool isHover = false;
  bool isAccepted = false;
  @override
  Widget build(BuildContext context) {
    return DragTarget(
      builder: (context, candidateData, rejectedData) {
        return Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            color: isHover
                ? widget.color.withValues(alpha: 0.7)
                : isAccepted
                ? widget.color
                : widget.color.withValues(alpha: 0.3),

            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: widget.color, width: 4),
          ),
          child: Center(child: isHover || isAccepted ? Icon(isAccepted ? Icons.check : Icons.arrow_downward, color: Colors.white, size: 40) : null),
        );
      },
      onMove: (details) {
        setState(() {
          isHover = true;
        });
      },
      onAcceptWithDetails: (details) {
        setState(() {
          isHover = false;
          isAccepted = true;
        });
      },
      onWillAcceptWithDetails: (details) {
        return details.data == widget.data;
      },
      onLeave: (data) {
        setState(() {
          isHover = false;
        });
      },
    );
  }
}
