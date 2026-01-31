import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/source/authscreens/signup_screen/signup_screen.dart';
import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
//import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
import 'package:my_todo_app/view/source/onbordingscreen/onbording_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isLoading();
  }
  isLoading()
  async{
    var userid= FirebaseAuth.instance.currentUser;
    if(userid==null)
      {
        Future.delayed(Duration(seconds: 3),(){
          Navigator.push(context, MaterialPageRoute(builder:
          (context) => OnbordingScreen()));
        });
      }
    else
      {
        Future.delayed(Duration(seconds: 3),(){
          Navigator.push(context, MaterialPageRoute(builder:
          (context)=> HomeScreen()));
        });
      }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: 200,
         decoration: BoxDecoration(
           image: DecorationImage(image: AssetImage('assets/images/todo image.webp'),
           fit: BoxFit.cover)
         ),
        )
      ),
    );
  }
}







// //import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:todo_app/fetch_data.dart';
// import 'package:todo_app/insert.dart';
//
// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});
//
//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }
//
// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     isloading();
//   }
//   isloading()
//   async{
//     //String userid=await FirebaseAuth.instance.currentUser!.uid;
//     var user=FirebaseAuth.instance.currentUser;
//     if(user== null)
//     {
//       Future.delayed(Duration(seconds: 2),(){
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Insert()));
//
//       });
//     }
//     else{
//       Future.delayed(Duration(seconds: 2),(){
//         Navigator.pushReplacement(context, MaterialPageRoute(builder: (
//             context
//             )=>FetchData()));
//       });
//
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: CircleAvatar(
//           radius: 50,
//           backgroundColor: Colors.grey,
//           child: Center(child: Text('TODO APP',style: TextStyle(color: Colors.orange),)),
//         ),
//       ),
//     );
//   }
// }
