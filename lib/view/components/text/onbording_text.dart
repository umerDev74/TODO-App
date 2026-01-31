import 'package:flutter/material.dart';
// google font download from google
//import 'package:google_fonts/google_fonts.dart';

class OnbordingText extends StatelessWidget {

  final String maintext;
  final Color textcolor;
  final double size;
  final FontWeight fontWeight;
  const OnbordingText({super.key,required this.maintext,
    required this.textcolor,
    required this.size,
    required this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(maintext,style: TextStyle(
      color: textcolor,fontSize: size,fontWeight: fontWeight,),);
  }
}

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class MainText extends StatelessWidget {
//
//   final String maintext;
//   final Color textcolor;
//   final double size;
//   final FontWeight fontWeight;
//   const MainText({super.key,required this.maintext,
//     required this.textcolor,
//     required this.size,
//     required this.fontWeight,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(maintext,style: TextStyle(
//       color: textcolor,fontSize: size,fontWeight: fontWeight,),);
//   }
// }