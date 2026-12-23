
//named parameter, default, required parameter
import 'package:counter_app/widget.dart/custom_appbar.dart';
import 'package:material_ui/material_ui.dart';

class Day3DartLab extends StatelessWidget {
   new({super.key});

//positional parameter is required and default
//always add [] on the positional parameter to make it optional
  int calculate(int a , [int? b]){
    return a+(b?? 0);
  }

//named parameter: {}, optional in default
double calculateAreaOfCircle({double pi=3.1415,required int radius}){
  return pi*radius*radius;

}

//callback function
int callBackExample(
  int Function(int value) 
  doubleIt,
   int price){
 return doubleIt(price);
}

var code = r''' //positional parameter is required and default
//always add [] on the positional parameter to make it optional
  int calculate(int a , [int? b]){
    return a+(b?? 0);
  }

//named parameter: {}, optional in default
double calculateAreaOfCircle({double pi=3.1415,required int radius}){
  return pi*radius*radius;

}

//callback function
int callBackExample(
  int Function(int value) 
  doubleIt,
   int price){
 return doubleIt(price);
}
''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: "Custom widget and dart functions"),
      body: SingleChildScrollView(
        child: Column(
          children: [
              Text("Calculate without optional value :${calculate(10)}"),
              Text("Calculate with optional value: ${calculate(10, 45)}"),
              Text(
                "Area of circle: ${calculateAreaOfCircle(radius: 45,
                pi: 3.141516 //PI VALUE OVERRIDE
                )}"
              ),
              Text("Doube IT: ${callBackExample((value)
              {
                return value*value;
              },
              345)}"),
              Container(
                color: Colors.black,
                child: SelectableText(code,
                style: TextStyle(
                  color: Colors.white,
                )),
              ),
        ],
        ),
      ),
    );
  }
}