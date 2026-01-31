import 'package:flutter/material.dart';

class LoginScreenText extends StatelessWidget {
  final String text;
  final Color textcolor;
  final IconData icon;
  final Color iconcolor;
  final double fontsize;
  final FontWeight fontWeight;
  final double iconsize;
  const LoginScreenText({super.key,
    required this.icon,
    required this.iconcolor,
    required this.iconsize,
    required this.text,
    required this.textcolor,
    required this.fontsize,
    required this.fontWeight,


  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: iconcolor,
          size: iconsize,
        ),
        SizedBox(width: 5,),
        Text(
          text,
          style: TextStyle(
              color: textcolor,
              fontSize: fontsize,
              fontWeight: fontWeight
          ),
        )
      ],);
  }
}
