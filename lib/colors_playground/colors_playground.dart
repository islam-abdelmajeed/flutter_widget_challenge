import 'package:flutter/material.dart';
import 'package:ui_challenges/colors_playground/widgets/drag_box_widget.dart';
import 'package:ui_challenges/colors_playground/widgets/draggable_widget.dart';

class ColorsPlayground extends StatelessWidget {
  const ColorsPlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Colors"),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Column(
          children: [
            Spacer(flex: 1),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DraggableWidget(data: 'red', color: Colors.red),
                DraggableWidget(data: 'blue', color: Colors.blue),
                DraggableWidget(data: 'teal', color: Colors.teal),
              ],
            ),
            Spacer(flex: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DragBoxWidget(data: 'red', color: Colors.red),
                DragBoxWidget(data: 'blue', color: Colors.blue),
                DragBoxWidget(data: 'teal', color: Colors.teal),
              ],
            ),
            Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
