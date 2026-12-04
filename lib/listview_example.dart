//st:> stateless widget
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
//custom widget
class Listviewexample extends StatelessWidget { //listview is widget
  const new({super.key});

  @override
  Widget build(BuildContext context) {
  
    return ListView(
      children: List.generate(100, (context){
        return Container(
          height:100,
          width: 100, //child doesn't take width
         color: Colors.brown,
         margin: EdgeInsets.all(10),
        );
      })
    );
  }
}