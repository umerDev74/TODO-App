import 'package:flutter/material.dart';

class RowButton extends StatelessWidget {
  final IconData icon;
  final Color iconcolor;
  final VoidCallback ontap;
  final String text;
  final Color textcolor;
  final double size;
  final FontWeight Fweight;
  const RowButton({super.key,
  required this.icon,
  required this.iconcolor,
  required this.ontap,
  required this.text,
  required this.textcolor,
  required this.size,
  required this.Fweight});

  @override
  Widget build(BuildContext context) {
    return  InkWell(
      onTap: ontap,
      child: Row(children: [
        Icon(icon,color: iconcolor,),
        SizedBox(width: 10,),
        Text(text,style: TextStyle(color: textcolor,fontSize: size,fontWeight: Fweight),),

      ],),
    );
  }
}
