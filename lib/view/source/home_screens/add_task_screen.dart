import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/icon_buttons/icon_button.dart';
import 'package:my_todo_app/view/components/buttons/icon_buttons/row+icon_button.dart';
import 'package:my_todo_app/view/components/text/onbording_text.dart';
import 'package:my_todo_app/view/components/text_form_fields/searchbar_textformfield.dart';
import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class AddTaskScreen extends StatefulWidget {

  final String? id;
  final String? reportData;
  final String? workData;
  const AddTaskScreen({super.key,
  this.id,
  this.reportData,
  this.workData});
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  TextEditingController Reportcontroller=TextEditingController();
  TextEditingController workcontroller=TextEditingController();
  DateTime pickedDate= DateTime.now();
  @override
  void initState() {
    super.initState();

    Reportcontroller.text = widget.reportData ?? '';
    workcontroller.text = widget.workData ?? '';
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10,),
        Row(
          children: [

            OnbordingText(maintext: 'Add task',
                textcolor: AppColor.secodrycolor,
                size: 18,
                fontWeight: FontWeight.w600),
            SizedBox(width: 300,),
            OnbordingText(maintext: 'Cancel',
                textcolor: AppColor.orangecolor,
                size: 14,
                fontWeight: FontWeight.w400),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: SearchbarTextformfield(hinttext: 'Finish Report',
              hintcolor: AppColor.primarycolor,
              textcolor: AppColor.primarycolor,
              controller: Reportcontroller,
              size: 16,
              Fweight: FontWeight.w400),
        ),
        SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.only(left: 10),
          child: OnbordingText(maintext: 'Category',
              textcolor: AppColor.secodrycolor,
              size: 18,
              fontWeight: FontWeight.w600),
        ),

          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: SearchbarTextformfield(hinttext: 'Work',
                hintcolor: AppColor.primarycolor,
                textcolor: AppColor.primarycolor,
                controller: workcontroller,
                size: 16,
                Fweight: FontWeight.w400,
            icon2: Icons.keyboard_arrow_down_sharp,icon2color: AppColor.primarycolor,
            ontap: (){
              showDialog(context: context, builder: (context)
              {
                 return AlertDialog(
                  title:
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Text('Select Category',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                         InkWell(
                           onTap: (){
                             Navigator.pop(context);
                           },child: Icon(Icons.close,color: AppColor.primarycolor,),
                         ),
                       ],
                     ),
                   content: Column(
                     mainAxisSize: MainAxisSize.min,
                     children: [
                     InkWell(
                         onTap: (){

                         },
                         child: Text('Work',style: TextStyle(color: AppColor.secodrycolor,fontSize: 16),)),
                     InkWell(
                         onTap: (){

                         },
                         child: Text('Personal',style: TextStyle(color: AppColor.orangecolor,fontSize: 16),)),
                     InkWell(
                         onTap: (){

                         },
                         child: Text('Shoppping',style: TextStyle(color: AppColor.neytralcolor,fontSize: 16),)),
                     InkWell(
                         onTap: (){

                         },
                         child: Text('Health',style: TextStyle(color: Colors.pink,fontSize: 16),)),
                   ],),
                 );
              });
              //Navigator.push(context, MaterialPageRoute(builder: (context)=>OnbordingScreen()));
            },),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: OnbordingText(maintext: 'Date',
                textcolor: AppColor.secodrycolor,
                size: 18,
                fontWeight: FontWeight.w600)),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: RowButton(icon: Icons.calendar_month,
                iconcolor: AppColor.neytralcolor,
                ontap: ()
                async{
                 DateTime? date= await showDatePicker(context: context,
                     firstDate: DateTime.now().subtract(Duration(days: 365*100)),
                     lastDate: DateTime.now().add(Duration(days: 365*100)));
                },
                text: 'Set due date',
                textcolor: AppColor.primarycolor,
                size: 16,
                Fweight: FontWeight.w400),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: RowButton(icon: Icons.timer,
                iconcolor: AppColor.orangecolor,
                ontap: ()
                async{
              TimeOfDay? time= await showTimePicker(context: context,
                  initialTime: TimeOfDay.now());
                },
                text: 'Set Time',
                textcolor: AppColor.primarycolor,
                size: 16,
                Fweight: FontWeight.w400),
          ),
          SizedBox(height: 10,),
          Padding(
              padding: const EdgeInsets.only(left: 10),
              child: OnbordingText(maintext: 'Reminder',
                  textcolor: AppColor.secodrycolor,
                  size: 18,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: RowButton(icon: Icons.notifications_active,
                iconcolor: AppColor.orangecolor,
                ontap: (){

                },
                text: 'Set Reminder',
                textcolor: AppColor.primarycolor,
                size: 16,
                Fweight: FontWeight.w400),
          ),
          SizedBox(height: 10,),
          Padding(
              padding: const EdgeInsets.only(left: 10),
              child: OnbordingText(maintext: 'Notes',
                  textcolor: AppColor.secodrycolor,
                  size: 18,
                  fontWeight: FontWeight.w600)),
          SizedBox(height: 10,),
          Center(
            child: Container(height: 150,width: 450,
            decoration: BoxDecoration(
              color: AppColor.lightblue
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: 'Make sure to research from internet',
                  border: InputBorder.none,
                ),
              ),
            ),
            ),
          ),
          SizedBox(height: 10,),
      InkWell(
        onTap: () async {

          try {
            if (widget.id != null)
            {
              await FirebaseFirestore.instance
                  .collection('add data')
                  .doc(widget.id)
                  .update({
                'task': Reportcontroller.text,
                'work': workcontroller.text,
              });
            } else {
              String id = DateTime.now().microsecondsSinceEpoch.toString();

              await FirebaseFirestore.instance
                  .collection('add data')
                  .doc(id)
                  .set({
                'task': Reportcontroller.text,
                'work': workcontroller.text,
                'id': id,
              });
            }
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );

          } catch (error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.toString()),
                duration: Duration(seconds: 2),
              ),
            );
          }
        },
        child: Align(
          alignment: Alignment.topRight,
          child: IconAddButton(
            icon: Icons.check,
            iconcolor: AppColor.whitecolor,
          ),
        ),
      )
      ],),
    );
  }
}
