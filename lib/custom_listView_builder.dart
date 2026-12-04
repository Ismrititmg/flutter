import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CustomListviewBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 50,
      padding: EdgeInsets.only(
        bottom: 100,

      ),
      // shrinkWrap: true,
      // physics: NeverScrollableScrollPhysics(),
      itemBuilder: (ctx, i){
        return Container(
          height: 150,
          margin: EdgeInsets.symmetric(vertical: 5),
          // margin: EdgeInsets.all(10), 
          width: 150,
          color: Colors.blue,
          child: Center(
            child: Text("index: $i"),
          ),
        );
      }, //int or i means index
    );
  }
}