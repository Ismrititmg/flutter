//appbar widget lai reuseable banako
import 'package:material_ui/material_ui.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget{
  const new({super.key, required this.title});
  final String title;



  @override
  Widget build(BuildContext context) {
    return AppBar(
        leading: IconButton(
          tooltip: "Go Back",
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_circle_left_outlined, color: Colors.white),
        ),
        title: Text(
          title,
          style: TextStyle(color: Colors.white,
          fontWeight: FontWeight.bold,
          ),
          ),
        backgroundColor: Colors.teal,
      );
  }

  @override
  // came by using: implement preferredSize
  Size get preferredSize => Size.fromHeight(55);
}