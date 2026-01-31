import 'package:flutter/material.dart';

class PasswordTextformfield extends StatefulWidget {

  final String hintText;
  final Color hintColor;
  final Color textColor;
  final TextEditingController controller;
  const PasswordTextformfield({super.key,
    required this.hintText,
    required this.hintColor,
    required this.textColor,
    required this.controller});
  @override
  State<PasswordTextformfield> createState() => _PasswordTextformfieldState();
}

class _PasswordTextformfieldState extends State<PasswordTextformfield> {
  bool isSecure=true;
  @override
  Widget build(BuildContext context) {

    return Container(
      height: 45,
      width: 400,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all()
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextFormField(
          obscureText: isSecure,
          controller: widget.controller,
          style: TextStyle(color: widget.textColor),
          decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.hintText,
              hintStyle: TextStyle(color:widget.hintColor),
              suffixIcon: IconButton(onPressed: (){
                if(isSecure==true)
                {
                  setState(() {
                    isSecure=false;
                  });
                }
                else
                {
                  setState(() {
                    isSecure=true;
                  });
                }
              }, icon: Icon(isSecure==true?Icons.visibility_off:Icons.visibility))
          ),
        ),
      ),
    );
  }
}