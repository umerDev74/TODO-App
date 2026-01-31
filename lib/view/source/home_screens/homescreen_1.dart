import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/icon_buttons/container_icon_button.dart';
import 'package:my_todo_app/view/components/buttons/text_button.dart';
import 'package:my_todo_app/view/components/text/onbording_text.dart';
import 'package:my_todo_app/view/components/text_form_fields/searchbar_textformfield.dart';
import 'package:my_todo_app/view/source/home_screens/add_task_screen.dart';
import 'package:my_todo_app/view/source/home_screens/profile_screen.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class Homescreen1 extends StatefulWidget {
  const Homescreen1({super.key});

  @override
  State<Homescreen1> createState() => _Homescreen1State();
}

class _Homescreen1State extends State<Homescreen1> {

  TextEditingController searchcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20,),
          Row(
            children: [
              SearchbarTextformfield(hinttext: 'Search for Tasks,Events',
                  hintcolor: AppColor.primarycolor,
                  textcolor: AppColor.primarycolor,
                  controller: searchcontroller,
                  icon: Icons.search,
              iconcolor: AppColor.primarycolor,
                size: 16,
                Fweight: FontWeight.w400,
              ),
              SizedBox(width: 50,),
              InkWell(
                onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder:
                 (context)=>ProfileScreen()));
                },
                child: CircleAvatar(
                  backgroundColor: AppColor.secodrycolor,
                  child: Icon(Icons.person,color: Colors.white,),
                ),
              ),
            ],
          ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: OnbordingText(maintext: 'Categories',
                textcolor: AppColor.primarycolor,
                size: 20,
                fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(children: [
              ContainerIconButton(icon: Icons.work,
                  iconcolor: AppColor.secodrycolor,
                  text: 'work',
                  textcolor: AppColor.secodrycolor,
                ontap: () {

                },),
              SizedBox(width: 10,),
              ContainerIconButton(icon: Icons.person,
                  iconcolor: AppColor.orangecolor,
                  text: 'Personal',
                  textcolor: AppColor.orangecolor,
                ontap: () {

                },),
              SizedBox(width: 10,),
              ContainerIconButton(icon: Icons.shopping_cart,
                  iconcolor: AppColor.neytralcolor,
                  text: 'Shopping',
                  textcolor: AppColor.neytralcolor,
                ontap: () {

                },),
              SizedBox(width: 10,),
              ContainerIconButton(icon: Icons.heart_broken_outlined,
                  iconcolor: Colors.pink,
                  text: 'Health',
                  textcolor: Colors.pink,
                ontap: () {

                },),
            ],),
          ),
          SizedBox(height: 40,),
          Padding(
            padding: const EdgeInsets.only(left: 20,right: 50),
            child: Row(
              children: [
                OnbordingText(maintext: 'Today,s task',
                    textcolor: AppColor.primarycolor,
                    size: 20,
                    fontWeight: FontWeight.w700),
                Spacer(),
               Textbutton(text: 'See all',
                   textcolor: AppColor.secodrycolor,
                   ontap: (){

                   }),
              ],
            ),
          ),
          SizedBox(height: 10,),
          Expanded(
            child: StreamBuilder(
                stream: FirebaseFirestore.instance.collection('add data').snapshots(),
                builder: (context,snapshots)
                {
                  return ListView.builder(
                    itemCount: snapshots.data!.docs.length,
                      itemBuilder: (context,index)
                      {
                        var data= snapshots.data!.docs[index];
                        return Card(
                          margin: EdgeInsets.all(8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                          child: ListTile(
                            onLongPress: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context)
                              =>AddTaskScreen(id: snapshots.data!.docs[index].id,
                                  reportData: snapshots.data!.docs[index].get('task'),
                                  workData: snapshots.data!.docs[index].get('work'))));
                            },
                            trailing: IconButton(onPressed: ()
                            {
                              showDialog(context: context,
                               builder: (context)
                               {
                                return AlertDialog(
                                title: Text('Confirm Delete'),
                                content: Text('Are you sure to Delete?',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                                actions: [
                                  TextButton(onPressed: ()
                                  async{
                                     await FirebaseFirestore.instance.collection('add data').
                                    doc(snapshots.data!.docs[index].id).delete();
                                     Navigator.pop(context);
                                  }, child: Text('Yes')),
                                  TextButton(onPressed: () {
                                    Navigator.pop(context);
                                  }, child: Text('No')),
                                ],
                                );
                                });
                            },
                            icon: Icon(Icons.delete,color: Colors.red,)),
                            tileColor: AppColor.lightblue,
                            title: Text(data['work']),
                            subtitle: Text(data['task']),
                          ),
                        );
                      });
                }),
          ),
        ],
      ),
    );
  }
}
