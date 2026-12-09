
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
       home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
           title:Text("My first App",
           style: TextStyle(color: Colors.white),),
           backgroundColor: Colors.indigo,
           //right side of the appbar
           actions: [
            Text("Hello sir,",
            style: TextStyle(color: Colors.white),),
          
            IconButton(onPressed: (){
            },
            icon: Icon(Icons.logout, color: Colors.red,),)
           ],
           leading: IconButton(onPressed: (){}, //drawer banauna, aarko page ma jana, left ma bhako 3 ta horizontal line aauxa, generally mathi ko kura lai
           icon: Icon(Icons.menu, color: Colors.white,),),
           shadowColor: Colors.amber,
           elevation: 10, //shadow n elevation are pairs
           shape: RoundedRectangleBorder(
            // borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10),
            // bottomRight: Radius.circular(10),)
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: Colors.orange,
              width: 3,
              
            ),
           ),
        ),
        body: Text("this is content"),
        floatingActionButton: FloatingActionButton(
          onPressed: (){},
         shape: CircleBorder(),
         backgroundColor: Colors.indigoAccent,
         child: Icon(Icons.add, color: Colors.white,),),
         floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat, //location: floting butten ko scafold ma hunxa
       ), //structure dinxa
    ); //root widget: all functionality here, routing.....
   
  }
}
