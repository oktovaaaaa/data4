import 'package:flutter/material.dart';

class ExpandedExample extends StatelessWidget{
  const ExpandedExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expanded Example")),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Text("Left"),
            Expanded(
              child: Container(
                color: Colors.blue[100],
                child: const Text(
                  "This is Expanded text, it will take all remaining space",
                  style: TextStyle(fontSize: 14),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const Text("Right"),
          ],
        ),
      ),
    );
  }
}
