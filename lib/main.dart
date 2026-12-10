
import 'package:counter_app/day2/widget_fundamental.dart';
import 'package:material_ui/material_ui.dart';

void main(){ //main function bata suru hunxa
  runApp(MyApp()); //my ko object
}
class MyApp extends StatelessWidget { 
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       home: WidgetFundamental(),
    ); //root widget: all functionality here, routing.....
   
  }
}
