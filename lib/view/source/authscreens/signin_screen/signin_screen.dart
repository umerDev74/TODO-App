import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/components/buttons/onbording_button/letsstart_button.dart';
import 'package:my_todo_app/view/components/text/login_text.dart';
import 'package:my_todo_app/view/components/text/onbording_text.dart';
import 'package:my_todo_app/view/source/authscreens/signup_screen/signup_screen.dart';
import 'package:my_todo_app/view/source/home_screens/home_screen.dart';
import 'package:my_todo_app/view/utills/app_colors/app_color.dart';
import '../../../components/buttons/small_button.dart';
import '../../../components/text_form_fields/costum_textformfield.dart';
import '../../../components/text_form_fields/password_textformfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailcontroller=TextEditingController();
  TextEditingController passwordcontroller=TextEditingController();
  signin()
  async {
    isLoading=true;
    setState(() {

    });
    await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailcontroller.text,
        password: passwordcontroller.text).then((onValue) {
          isLoading=false;
          setState(() {

          });
      Navigator.push(context, MaterialPageRoute(
          builder: (context) => HomeScreen()));
    })
        .onError((error, handleError) {
      isLoading=false;
      setState(() {

      });
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${error.toString()}'),
            duration: Duration(seconds: 3),)
      );
    });

  }

  bool isLoading=false;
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
                OnbordingText(maintext: 'Welcome Back',
                    textcolor: AppColor.primarycolor,
                    size: 28,
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 40,),
              OnbordingText(maintext: 'Login',
                  textcolor: AppColor.secodrycolor,
                  size: 24, fontWeight: FontWeight.w700),
              SizedBox(height: 40,),
              LoginScreenText(icon: Icons.email,
                  iconcolor: AppColor.primarycolor,
                  iconsize: 10,
                  text: 'Enter Your email',
                  textcolor: AppColor.primarycolor,
                  fontsize: 10,
                  fontWeight: FontWeight.w400),
              SizedBox(height: 5),
              CustomTextFormField(hintText: 'Enter your email',
                  hintColor:AppColor.primarycolor,
                  textColor: AppColor.primarycolor,
                  controller: emailcontroller),
              SizedBox(height: 30,),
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
              InkWell(onTap: (){

              },
                child: Center(child: Text('Forget Password?',style: TextStyle(color: AppColor.secodrycolor),)),),
              SizedBox(height: 40,),
              Center(
                  child:
                  // InkWell(
                  //      onTap: ()

                  //async{
                  // await FirebaseAuth.instance.signInWithEmailAndPassword(
                  //     email: email, password: password).then((onValue){
                  //       // loading flase, thne setstate
                  //   // navigate to home screen
                  // }).onError((error,hndleError){
                  //   // laoding flase
                  //   print('Error:$error');
                  // });

                  //  Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
                  // {                 },

                  isLoading?Center(child: CircularProgressIndicator())
                  :LetsstartButton(text: 'Sign in',
                    textcolor: AppColor.whitecolor,
                    size: 20,
                    ontap: (){
                     signin();
                    },
                    fontweight: FontWeight.w700),),
              SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.only(left: 130),
                child:
                SmallButton(text: 'Dont hane an account?',
                  textcolor: AppColor.primarycolor,
                  fontWeight: FontWeight.w500,
                  buttontext: 'Sign up',
                  buttoncolor: AppColor.secodrycolor,
                  ontap: () {
                    Navigator.push(context, MaterialPageRoute(builder:
                        (context)=> SignUpScreen()));
                  },
                ),
              ),
              SizedBox(height: 40,),
              Center(child: Text('OR',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
              SizedBox(height: 40,),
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
