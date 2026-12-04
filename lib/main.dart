import 'package:counter_app/custom_gridview.dart';
import 'package:counter_app/custom_gridview_builder.dart';
import 'package:counter_app/custom_listView_builder.dart';
import 'package:counter_app/listview_example.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main(List<String> args) {
  runApp(MyFirstApp());
}
//stateful widget
//stateless widget
//material app
//scaffold

// class MyFirstApp extends StatelessWidget {
//   const MyFirstApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     //TODO: implement build
//     //root weidget
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.teal,
//           title: Text("Smart todo",
//           style: TextStyle(color: Colors.white)),
//           leading: Icon(Icons.menu),
//         ),
//         body: Text("HELLO ALL"),
//       ),
//     );
//   }
// }

class MyFirstApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    //root weidget
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Smart todo",
      //scaffold contains all the initial structure of the app
      //appbar, body, floatingactionbutton, drawer, enddrawer, persistent footer buttons
      home: Scaffold(
        extendBody: true,
        appBar: AppBar(
          centerTitle: true,
          title: Text("Smart todo", style: TextStyle(color: Colors.amber)),
          backgroundColor: Colors.teal,
          // leading: IconButton(
          //   onPressed: () {},
          //   icon: Icon(Icons.menu, color: Colors.white),
          // ),
          actions: [
            IconButton(onPressed: (){},
            icon: Icon( Icons.settings, color: Colors.white)),
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.people, color: Colors.white),
            ),
          ],
        ),
        //fontsize , fontweight
        // body: Center(
        //   child: Text(
        //     "Smart todo Content",
        //     style: TextStyle(
        //       fontSize: 30,
        //       fontWeight: FontWeight.bold,
        //       fontStyle: FontStyle.italic,
        //     ),
        //     textAlign: TextAlign.center,
        //   ),
        // ),
       // body: SingleChildScrollView(
         // scrollDirection: Axis.vertical,
          //physics: BouncingScrollPhysics(),
        // child:SizedBox(
        //   width: double.infinity,
        //   child: Wrap(
        //     spacing: 20,
        //     runSpacing: 30,
        //     alignment: WrapAlignment.start,
        //     runAlignment: WrapAlignment.spaceAround,
        //     // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //     children: [
        //       ...List.generate(50, (content){
        //         return Container(height:100, width:100, color: Colors.deepOrange, margin: EdgeInsets.all(10),);
        //       })
        //     ],
        //   )
        // )
        // ),
        // body: Listviewexample(),
        // body: CustomGridview(),
        // body: CustomGridviewBuilder(),
        
        body: Column(
          children: [
            Text(
              "Todo List",
              textAlign: TextAlign.center,

            ),
            Expanded(child: CustomListviewBuilder()),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            debugPrint("Qr code scanned");
          },
          shape: CircleBorder(),
          child: Icon(Icons.qr_code),
          
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        drawer: Drawer(
          child: Text("mummyyy") ,),
          bottomNavigationBar: BottomAppBar(
            color: Colors.teal,
            shape: const CircularNotchedRectangle(),
            notchMargin: 15,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: (){
                  debugPrint("Home is clicked");
                },
                icon: Icon(Icons.home),
                color: Colors.white,
                ),
                IconButton(onPressed: (){
                  debugPrint("receipt_long is clicked");
                },
                  icon:Icon(Icons.receipt_long),
                  color: Colors.white,
                ),
                IconButton(onPressed: (){},
                  icon: Icon(Icons.payment),
                  color: Colors.white,
                ),
                IconButton(onPressed: (){},
                  icon: Icon(Icons.local_offer),
                  color: Colors.white,
                ),
              ],
          ),
            
          )
      ),
    );
  }
}

