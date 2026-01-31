import 'package:flutter/material.dart';

class Textbutton extends StatelessWidget {

  final String text;
  final Color textcolor;
  final VoidCallback ontap;
  const Textbutton({super.key,
  required this.text,
  required this.textcolor,
  required this.ontap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: ontap,
        child: Text(text,style: TextStyle(color: textcolor),));
  }
}
