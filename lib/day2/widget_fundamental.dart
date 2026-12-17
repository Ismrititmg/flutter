import 'package:counter_app/day2/day2_dart_labscreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class WidgetFundamental extends StatelessWidget {
  const WidgetFundamental({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: "Go Back",
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_circle_left_outlined, color: Colors.white),
        ),
        title: Text("Widget Fundamental"),
        backgroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              "My Name: Smriti Tamang",
              style: TextStyle(
                color: Colors.red,
                fontSize: 60,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                shadows: [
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
                style: TextStyle(color: Colors.orange),
                children: [
                  TextSpan(
                    text: "Smriti",
                    style: TextStyle(color: Colors.red),
                  ),
                  TextSpan(
                    text: "Tamang",
                    style: TextStyle(color: Colors.yellow),
                  ),
                ],
              ),
              style: TextStyle(color: Colors.teal, fontSize: 30),
            ),
            SizedBox(
              height: 50,
              width: 50,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.green),
              ),
            ),
            Container(
              height: 200,
              width: 200,
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: Colors.yellow,
                border: Border.all(color: Colors.red, width: 3),
                // borderRadius: BorderRadius.only(topLeft: Radius.circular(20),
                // bottomRight: Radius.circular(40),)
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    offset: Offset(0, 5),
                    blurRadius: 10,
                    spreadRadius: 10,
                    blurStyle: BlurStyle.solid,
                  ),
                ],

                gradient: LinearGradient(
                  colors: [Colors.red, Colors.blue, Colors.purple],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
              ),
            ),
            Icon(
              Icons.chat,
              color: Colors.teal,
              size: 80,
              fontWeight: FontWeight.w600,
              shadows: [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(7, 7),
                  blurRadius: 10,
                  spreadRadius: 10,
                  blurStyle: BlurStyle.solid,
                ),
              ],
            ),
            Myimage(),
            CircularProgressIndicator(
              color: Colors.yellow,
              strokeWidth: 40,
            ), //android loading
            // LinearProgressIndicator(), //android loading
            // RefreshProgressIndicator(),
            CupertinoActivityIndicator(color: Colors.cyanAccent, radius: 40),
            MaterialButton(
              onPressed: () {},

              color: Colors.red,
              height: 50,
              mouseCursor: SystemMouseCursors.click,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text("CLICK me", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //routing to next page
          Navigator.of((context)).push(
            CupertinoPageRoute(
              builder: (ctx) {
                return Day2DartLabscreen();
              },
            ),
          );
        },
        backgroundColor: Colors.amber,
        tooltip: "Open Dart Lab",
        child: Icon(Icons.code),
      ),
    );
  }
}

class Myimage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      //hot restart
      "assets/ocean.jpg",
      width: 200,
      color: Colors.red.withValues(alpha: 0.05),
      colorBlendMode: BlendMode.srcATop,
      errorBuilder: (b, o, s) {
        return Container(
          height: 200,
          width: 200,
          child: Center(
            child: Icon(
              Icons.image_not_supported,
              size: 100,
              color: Colors.red,
            ),
          ),
        );
      },
      fit: BoxFit.cover,
      frameBuilder: (ctx, child, frame, loaded) {
        //image lai frame garne
        return Container(
          height: 210,
          width: 210,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: child,
        );
      },
    );
  }
}
