import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_todo_app/view/source/authscreens/signin_screen/signin_screen.dart';
import 'package:my_todo_app/view/source/onbordingscreen/onbording_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = '';
  String email = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  fetchUserData() async {
    // try {
    String uid = FirebaseAuth.instance.currentUser!.uid;

    final userDoc = await FirebaseFirestore.instance
        .collection('userData')
        .doc(uid)
        .get();

    setState(() {
      name = userDoc['name'];
      email = userDoc['email'];
      isLoading = false;
    });
    // } catch (e) {
    //   isLoading = false;
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text(e.toString())),
    //   );
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body:
      isLoading? const Center(child: CircularProgressIndicator())
       :Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.orange,
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 30),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Name'),
              subtitle: Text(name),
            ),

            Divider(),

            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: Text(email),
            ),
            SizedBox(height: 150,),
            Row(children: [
              Text('Log out',style: TextStyle(color: Colors.black,fontSize: 18),),
              Spacer(),
              TextButton(onPressed: ()
              async{
                await FirebaseAuth.instance.signOut().then((value)
                {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder:
                  (context)=>LoginScreen()));
                });
              },
                child: Row(
                  children: [
                    Text('Log out',style: TextStyle(
                    color: Colors.red)
                    ),
                    Icon(Icons.logout),
                  ],
                )),
            ],)
          ],
        ),
      ),
    );
  }
}
