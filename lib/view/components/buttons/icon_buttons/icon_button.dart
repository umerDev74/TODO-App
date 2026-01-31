import 'package:flutter/material.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class IconAddButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final Color iconcolor;

  const IconAddButton({super.key,required this.icon,
    this.color= Colors.blue,
    required this.iconcolor});

  @override
  Widget build(BuildContext context) {
    return
      Container(height: 55,width: 55,
        decoration: BoxDecoration(
          color:AppColor.whitecolor,
        ),
        child: CircleAvatar(
            backgroundColor: color,
            child: Icon(icon,color: iconcolor,)
        ),
      );
  }
}
