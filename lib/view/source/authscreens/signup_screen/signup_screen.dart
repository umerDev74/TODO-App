import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/onbording_button/letsstart_button.dart';
import 'package:my_todo_app/view/components/text/onbording_text.dart';
import 'package:my_todo_app/view/source/authscreens/signin_screen/signin_screen.dart';
import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';
import '../../../components/buttons/small_button.dart';
import '../../../components/text/login_text.dart';
import '../../../components/text_form_fields/costum_textformfield.dart';
import '../../../components/text_form_fields/password_textformfield.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController usernamecontroller=TextEditingController();
  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  signup()
  async{
    isloading=true;
    setState(() {

    });
    await FirebaseAuth.instance.createUserWithEmailAndPassword(email: emailcontroller.text,
        password: passwordcontroller.text).then((value)
    async{
      isloading=false;
      setState(() {

      });
      // String id= DateTime.now().microsecond.toString();
      String userid= await FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance.collection('userData')
          .doc(userid).set({
        'name': usernamecontroller.text,
        'email':emailcontroller.text,
        'id':userid
      });

      emailcontroller.clear();
      passwordcontroller.clear();
      usernamecontroller.clear();
      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
    }).onError((error,handleError){
      isloading=false;
      setState(() {

      });
      ScaffoldMessenger.of(context).showSnackBar(
//                      SnackBar(content: Text('wrong email'),
          SnackBar(content: Text('${error.toString()}'),
            duration: Duration(seconds: 2),)
      );
    });
  }
  bool isloading=false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30,),
              Center(
                child:
                  OnbordingText(maintext: 'Create Account',
                      textcolor: AppColor.primarycolor,
                      size: 28,
                      fontWeight: FontWeight.w700),
                // MainText(maintext: 'Create Account', textcolor: App_Colors.primarycolor,
                //     size: 28, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 30,),
              OnbordingText(maintext: 'Sign up',
                  textcolor: AppColor.secodrycolor,
                  size: 24,
                  fontWeight: FontWeight.w700),
              // MainText(maintext: 'Sign up', textcolor: App_Colors.secodrycolor,
              //     size: 24, fontWeight: FontWeight.w700),
              SizedBox(height: 30,),
              LoginScreenText(icon: Icons.person,
                  iconcolor: AppColor.primarycolor,
                  iconsize: 10,
                  text: 'Your Username',
                  textcolor: AppColor.primarycolor,
                  fontsize: 10,
                  fontWeight: FontWeight.w400),
              SizedBox(height: 5,),
              CustomTextFormField(hintText: 'Enter your name',
                  hintColor: AppColor.primarycolor,
                  textColor: AppColor.primarycolor,
                  controller: usernamecontroller),
              SizedBox(height: 20,),
              LoginScreenText(icon: Icons.email,
                  iconcolor: AppColor.primarycolor,
                  iconsize: 10,
                  text: 'Your email',
                  textcolor: AppColor.primarycolor,
                  fontsize: 10,
                  fontWeight: FontWeight.w400),
              SizedBox(height: 5,),
              CustomTextFormField(hintText: 'Enter your email',
                  hintColor: AppColor.primarycolor,
                  textColor: AppColor.primarycolor,
                  controller: emailcontroller),
              SizedBox(height: 20,),
              LoginScreenText(icon: Icons.lock,
                  iconcolor: AppColor.primarycolor,
                  iconsize: 10,
                  text: 'Password',
                  textcolor: AppColor.primarycolor,
                  fontsize: 10,
                  fontWeight: FontWeight.w400),
              SizedBox(height: 5,),
              PasswordTextformfield(hintText: 'Enter your password',
                  hintColor:AppColor.primarycolor,
                  textColor: AppColor.primarycolor,
                  controller: passwordcontroller),
              SizedBox(height: 50,),
              //  isloading?CircularProgressIndicator():InkWell(
              //     onTap: ()
              // {signup();},
              isloading?Center(child: CircularProgressIndicator())
                :LetsstartButton(text: 'Sign up',
                  textcolor: AppColor.whitecolor,
                  size: 20,
                  ontap: (){
                  signup();
                  },
                  fontweight: FontWeight.w700),
              // Lets_Start_Button(text: 'sign up',
              //   textcolor: App_Colors.whitecolor,
              //   size: 20,
              //   fontweight:FontWeight.w700,
              //   ontap: ()
              //   {
              //     signup();
              //   },
              // ),
              /* Center(
                child: Lets_Start_Button(text: 'Sign up',
                    textcolor: App_Colors.whitecolor,
                    size: 20,
                    fontweight: FontWeight.w700,
                  navigate_to: HomeScreen(),),
              ),*/
              SizedBox(height: 20,),
              Padding(
                  padding: const EdgeInsets.only(left: 180),
                  child:
                  SmallButton(text: 'Already a user?',
                      textcolor:AppColor.primarycolor,
                      fontWeight: FontWeight.w500,
                      buttontext: 'Sign in',
                      buttoncolor: AppColor.secodrycolor,
                      ontap: (){
                        Navigator.push(context, MaterialPageRoute(builder:
                            (context)=>LoginScreen()));
                      })
              ),
              SizedBox(height: 40,),
              Center(child: Text('OR',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
              SizedBox(height: 30,),
              Padding(
                padding: const EdgeInsets.only(left: 80),
                child: Row(children: [
                  Container(height: 44,width: 44,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/facebook.png')),
                    ),
                  ),
                  SizedBox(width: 30,),
                  Container(height: 44,width: 44,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/insta.png')),
                    ),
                  ),
                  SizedBox(width: 30,),
                  Container(height: 44,width: 44,
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage('assets/images/twitter.png')),
                    ),
                  ),
                ],),
              )

            ],
          ),
        ),
      ),
    );
  }
}