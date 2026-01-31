import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/onbording_button/letsstart_button.dart';
import 'package:my_todo_app/view/components/text/onbording_text.dart';
import 'package:my_todo_app/view/source/authscreens/signin_screen/signin_screen.dart';
import 'package:my_todo_app/view/source/authscreens/signup_screen/signup_screen.dart';
import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
import 'package:my_todo_app/view/source/onbordingscreen/splash_screen.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(scrollDirection: Axis.vertical,
          child: Column(children: [
            Center(
              child: Container(
                height: 400,
                width: 500,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage('assets/images/onboarding illustartion.png'))
                ),
              ),
            ),
            SizedBox(height: 20,),
            OnbordingText(maintext: 'Simplify',
                textcolor: AppColor.primarycolor,
                size: 24,
                fontWeight: FontWeight.w700),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OnbordingText(maintext: 'Conquer',
                    textcolor: AppColor.primarycolor,
                    size: 24,
                    fontWeight: FontWeight.w700),

                OnbordingText(maintext: 'Your Day',
                    textcolor: AppColor.secodrycolor,
                    size: 24,
                    fontWeight: FontWeight.w700),
              ],),
            SizedBox(height: 20,),
            OnbordingText(maintext: 'Take control of your task and',
                textcolor: AppColor.primarycolor,
                size: 18,
                fontWeight: FontWeight.w400),
            OnbordingText(maintext: 'achieve your goals',
                textcolor: AppColor.primarycolor,
                size: 18,
                fontWeight: FontWeight.w400),
            SizedBox(height: 40,),
            LetsstartButton(text: 'Lets Start',
                textcolor: AppColor.whitecolor,
                size: 20,
                ontap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)
              => SignUpScreen()));
                },
                fontweight: FontWeight.w700)
          ],),
        ),
      ),
    );
  }
}
