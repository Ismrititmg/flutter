import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class WidgetFundamental extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Widget Fundamental"),
        backgroundColor: Colors.amber
      ),
      body: Column(
         children:[
        Text(
          "My Name: Smriti Tamang",
        style: TextStyle( 
          color: Colors.red,
          fontSize: 60,
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
          shadows:[
            Shadow(
              color: Colors.lightBlue,
              offset: Offset(-5, -5),
              blurRadius: 2,
            ),
            Shadow(
              color: Colors.purpleAccent,
              offset: Offset(10, 8),
              blurRadius: 5,
            ),
          ],
           ),
        ),
        Text.rich(
          TextSpan(
            text: "My Name:",
            style: TextStyle(color: Colors.orange,),
            children: [
              TextSpan(
            text: "Smriti",
            style: TextStyle(color: Colors.red),
          ),
          TextSpan(
            text: "Tamang",
            style: TextStyle(color:Colors.yellow),
          ),
            ],
          ),
          style: TextStyle( color: Colors.teal,
          fontSize: 30
          ),
        ),
        SizedBox(
          height: 50,
          width: 50,
          child: DecoratedBox(decoration: BoxDecoration(
            color: Colors.green,
          ),
          ),
        ),
        Container(
        height: 200,
        width: 200,
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(shape: BoxShape.rectangle,
        color: Colors.yellow,
        border: Border.all(color: Colors.red,
        width: 3,
        ),
        // borderRadius: BorderRadius.only(topLeft: Radius.circular(20),
        // bottomRight: Radius.circular(40),)
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black,
            offset: Offset(0, 5),
            blurRadius: 10,
          )
        ],
        gradient: LinearGradient(colors: [
          Colors.red,
          Colors.blue,
          Colors.purple,
        ],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        ),
        ),
        ),
      ],
      ),
     
      floatingActionButton: FloatingActionButton(onPressed: () {},
      backgroundColor: Colors.amber,
      tooltip: "Open Dart Lab",
      child: Icon(Icons.code),
      )
    );
  }
}