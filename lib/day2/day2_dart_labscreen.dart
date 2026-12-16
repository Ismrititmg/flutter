import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Day2DartLabscreen extends StatelessWidget {
  new({super.key});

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Day 2 dart lab",
         style: TextStyle(
          color: Colors.white
        ),
        ),
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            //mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                "Dart Code Here",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              Row(
                children: [
                  Text("DateTime", style: titleStyle),
                  Text(":", style: colonStyle),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${DateTime.now()}", style: valueStyle),
                      Text(
                        "Today",
                        style: titleStyle.copyWith(
                          color: Colors.red
                        ),
                      ),
                    ],
                  ),
                ],
              ),
               customListTitle(
                context,
                leadingText: "1",
                title: "Flutter",
                subtitle: "sdk: software development kit",
                trailing: Icons.flutter_dash,
              ),
              customListTitle(
                context,
                leadingText: "2",
                title: "Dart",
                subtitle: "programming Language",
                trailing: Icons.code,
              ),
            ],
          ),
        ),
      ),
    );
  }

    Card customListTitle(BuildContext context, {String?leadingText, String? title, String? subtitle, IconData? trailing, String? toastMsg}) {
    return Card(
              elevation: 8,
              color: Colors.white,
              child: ListTile(
                leading: Text(
                  leadingText ?? "N/A",
                  style: titleStyle,
                ),
                title: Text(
                  title ?? "Title here...",
                  style: colonStyle,
                ),
                subtitle: Text(
                  subtitle ?? "subtitle here...",
                  style: valueStyle,
                  ),
                trailing: Icon(
                  trailing ?? Icons.disabled_by_default
                ),
                onTap: (){
                  debugPrint("List tapped");
                  ScaffoldMessenger.of(
                    context,
                    ).showSnackBar(
                      SnackBar(
                        content: Text(
                          toastMsg ?? "No any message to show",
                          style: colonStyle,
                        ),
                        backgroundColor: Colors.lightBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30), 
                            topRight: Radius.circular(30),
                          ),
                        ),
                        dismissDirection: DismissDirection.up,
                        showCloseIcon: true,
                      ),
                    );
                },
              ),
            );
  }
}