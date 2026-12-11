import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Day2DartLabscreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Day 2 dart lab", 
        style: TextStyle(
          color: Colors.white
        )
        ),
      ),
      body: Text("Dart Lab"),
    );
  }
}
