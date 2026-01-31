import 'package:flutter/material.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class LetsstartButton extends StatelessWidget {
  final VoidCallback ontap;
  final String text;
  final Color textcolor;
  final double size;
  final FontWeight fontweight;
  const LetsstartButton({super.key,required this.text,
    required this.textcolor,
    required this.size,
    required this.ontap,
    required this.fontweight,});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Container(
        height: 45,width: 400,
        decoration: BoxDecoration(
            color:AppColor.secodrycolor,
            borderRadius: BorderRadius.circular(30)
        ),
        child:
        Center(child: Text(text,style: TextStyle(color: textcolor,fontSize: size,
            fontWeight: fontweight),)),
      ),
    );
  }
}