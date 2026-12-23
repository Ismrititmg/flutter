import 'package:counter_app/day3/day3_dart_lab.dart';
import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

class CustomWidgetExample extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          "Day 3: Custom Widget",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          //expanded example
          Row(
            children: [
              Icon(Icons.assessment_rounded,),
              Expanded(child: 
              Text(
                "Expanded widget",
                textAlign: TextAlign.center,
              )
              ),
              Icon(Icons.airport_shuttle),
            ],
          ),
          //Expanded: flex property
          Row(
            children: [
              Flexible(flex: 3, child: Container(color: Colors.red,
              height: 80,)),
              Expanded(child: Container(color: Colors.yellow, height: 80,)),
            ],
          ),
          //spacer
          Row(children: [
            Text("Number: "),
            const Spacer(),
            Text("22154543"),
          ],
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            CupertinoPageRoute(
              builder: (ctx)=> Day3DartLab(), //day3dartlab include bhayo
          )
          );
        },
        tooltip: "Go to dart code",
        child: Icon(Icons.code),
      ),
    );
  }
}
