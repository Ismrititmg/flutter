import 'package:counter_app/widget.dart/Custom_list_tile.dart';
import 'package:counter_app/day2/widget_fundamental.dart';
import 'package:counter_app/day3/custom_widget_example.dart';
import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  //main function bata suru hunxa
  runApp(MyApp()); //my ko object
}

class MyApp extends StatelessWidget {
  new({super.key});

  var menus = <String, Widget>{
    "Day 1: First flutter App": const Text("day 1"),
    "Day 2: widget fundamental": const WidgetFundamental(),
    "Day 3: Custom Widget": const CustomWidgetExample(),
  };

  var titleStyle = TextStyle(
    color: Colors.blueGrey,
    fontWeight: FontWeight.bold,
    fontSize: 20,
  );
  var colonStyle = TextStyle(
    color: Colors.purple,
    fontSize: 18,
    fontWeight: FontWeight.w700,
  );
  var valueStyle = TextStyle(
    color: Colors.teal,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Day Menus", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        body: Builder(
          //wrap with builder
          builder: (context) {
            var count = 0;
            return SingleChildScrollView(
              child: Column(
                children: [
                  for (var m in menus.entries)
                    CustomListTileWidget(
                      titleStyle: titleStyle,
                      colonStyle: colonStyle,
                      valueStyle: valueStyle,
                      context: context,
                      title: m.key,
                      subtitle: "N/A",
                      trailing: Icons.arrow_right,
                      leadingText: "${count++}",
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).push(CupertinoPageRoute(builder: (ctx) => m.value));
                      },
                    ),
                ],
              ),
            );
          },
        ),
      ),
    ); //root widget: all functionality here, routing.....
  }
}
