import 'package:flutter/material.dart';

class SmallButton extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final Color textcolor;
  final FontWeight fontWeight;
  final String buttontext;
  final Color buttoncolor;
  const SmallButton({super.key,required this.text,
    required this.textcolor,required this.fontWeight,
    required this.buttontext,required this.buttoncolor,
    required this.ontap});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(text,style: TextStyle(color: textcolor,fontWeight: fontWeight),),
      SizedBox(width: 6,),
      InkWell(onTap: ontap,
          child:
          Text(buttontext,style: TextStyle(color: buttoncolor),)),
    ],);
  }
}