import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/icon_buttons/icon_button.dart';
import 'package:my_todo_app/view/source/home_screens/add_task_screen.dart';
import 'package:my_todo_app/view/source/home_screens/homescreen_1.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int index=0;
  final Screens=[
   Homescreen1(),//--- 0 index screen
    Center(child: Text('Calender Screen')),//--- 1 index screen
    Center(child: Text('Note Screen')),//--- 2 index screen
    Center(child: Text('Setting Screen')),//--- 3 index screen
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (value){
            index=value;
            setState(() {

            });
          },
          backgroundColor: Colors.yellow,
          selectedItemColor:AppColor.secodrycolor,
          unselectedItemColor: Colors.black54,
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month),label: 'Calender'),
            BottomNavigationBarItem(icon: Icon(Icons.note_alt),label: 'Note'),
            BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'Setting'),
          ] ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder:
        (context)=>AddTaskScreen()));
      },
        //elevation: 0, // shadow double na ho
       // backgroundColor: Colors.transparent,//important
        child: IconAddButton(icon: Icons.add,
          iconcolor: AppColor.whitecolor),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      body:
      Screens.elementAt(index),
    );
  }
}
