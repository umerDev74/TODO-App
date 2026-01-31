import 'package:flutter/material.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class ContainerIconButton extends StatelessWidget {

  final IconData icon;
  final Color iconcolor;
  final String text;
  final Color textcolor;
  final VoidCallback ontap;
  const ContainerIconButton({super.key,
  required this.icon,
  required this.iconcolor,
  required this.text,
  required this.textcolor,
  required this.ontap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 88,width: 80,
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.secodrycolor),
        borderRadius: BorderRadius.circular(10),
      ),
      child:
      InkWell(
        onTap: ontap,
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,color: iconcolor,),
          Text(text,style: TextStyle(color: textcolor),)
          ],),
      ),
    );
  }
}
