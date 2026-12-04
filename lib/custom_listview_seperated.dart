// it is similar to the custon_Listvie_builder.dart copypaste in that file doest not support space between two or more box so we use seperated to seperated between two or more box
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CustomListviewSeperated extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 1000,
      itemBuilder: (ctx, i){
        return Container(
          height: 150,
          // margin: EdgeInsets.all(10), 
          width: 150,
          color: Colors.blue,
          child: Center(
            child: Text("index: $i"),
          ),
        );
      }, //int or i means index
      separatorBuilder: (ctx, i){ //widget kok bich ma text or else kei halna dinxa
        return SizedBox(
          height: 20,
          // child: Text("Hello this is me"),
          child: i%2 == 0 ? Text("Hello this is me") : 
          SizedBox.shrink(), //evenly show the the text
          );
      },
    );
  }
}