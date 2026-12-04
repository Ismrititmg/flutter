import 'package:material_ui/material_ui.dart';

class CustomGridview extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView(
      // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      //   crossAxisCount: 4,
      //   mainAxisSpacing: 10, //vertically space
      //   crossAxisSpacing: 5, //horizental space
      //   childAspectRatio: 1.5 //hight half hudai kanxa width badxa
      // ),

      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 150, //size herera kati extend garne kam garxa
        mainAxisSpacing: 10,
        crossAxisSpacing: 8
      ),
        children: List.generate(50, (i){
          return Container(
            height: 100,
            width: 100,
            color: Colors.yellow,
            child: Text("index: $i"),
          );
        }),
    );
  }
}