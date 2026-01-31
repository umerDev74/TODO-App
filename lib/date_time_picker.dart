import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimePicker extends StatefulWidget {
  const DateTimePicker({super.key});

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
 }

class _DateTimePickerState extends State<DateTimePicker> {

  DateTime PickedDate=DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Date Time Picker',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          spacing: 30,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(DateFormat('dd/MM/yyyy  hh:mm:ss a').format(PickedDate)),
            ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,
                foregroundColor: Colors.white),
                onPressed: ()
            async{
              DateTime?date=await showDatePicker(context: context,
                  firstDate: DateTime.now().subtract(Duration(days: 365*100)),
                  lastDate: DateTime.now().add(Duration(days: 365*100)));
              if(date != null)
              {
                setState(() {
                  PickedDate=date;
                });
              }
            },
                child: Text('Picked Date')),
            ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,
                foregroundColor: Colors.white),
                onPressed: ()
            async{
              TimeOfDay? time=await showTimePicker(context: context,
                  initialTime: TimeOfDay.now());
            },
                child: Text('Pick Time'))
        ],),
      ),
    );
  }
}
