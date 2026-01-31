import 'package:flutter/material.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class SearchbarTextformfield extends StatelessWidget {

  final String hinttext;
  final VoidCallback? ontap;
  final Color hintcolor;
  final Color textcolor;
  final IconData? icon;
  final Color? iconcolor;
  final IconData? icon2;
  final Color? icon2color;
  final double size;
  final FontWeight Fweight;
  final TextEditingController controller;
  const SearchbarTextformfield({super.key,
  required this.hinttext,
  required this.hintcolor,
  required this.textcolor,
  required this.controller,
  required this.size,
  required this.Fweight,
  this.icon,
  this.iconcolor,
  this.icon2,
  this.icon2color,
  this.ontap});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 45,
      width: 400,
      decoration: BoxDecoration(
        color: AppColor.lightblue,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          controller: controller,
          style: TextStyle(color: textcolor,fontSize: size,fontWeight: Fweight),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hinttext,
            hintStyle: TextStyle(color: hintcolor),
            prefixIcon:
              Icon(icon,
              color: iconcolor,),
            suffixIcon: InkWell(
              onTap: ontap,
              child: Icon(icon2,
              color: icon2color,),
            ),
          ),
        ),
      ),
    );
  }
}
