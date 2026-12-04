
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomGridviewBuilder extends StatelessWidget {

  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: 
     
        SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        ),
      itemBuilder: (context, index){
        return Container(
        color: Colors.deepPurple,
        child: Center(
          child: Text(
            "Index: $index",
            style: TextStyle(color: Colors.white),
          ),
        ),
        );
      }
  
    );
      
    
  }
}
