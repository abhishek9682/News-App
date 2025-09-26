import 'package:flutter/material.dart';

import '../Component/Custom Button.dart';
import '../home_page.dart';

class Login_user extends StatefulWidget {
  const Login_user({super.key});

  @override
  State<Login_user> createState() => _Login_userState();
}

class _Login_userState extends State<Login_user> {
  TextEditingController name=TextEditingController();
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.lightBlue,
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text("Authorization",style: TextStyle(fontSize: 25),),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              ), 
            color: Colors.orangeAccent,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 40,top: 20,left: 30,right: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: 20,),
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.teal.withOpacity(0.2),
                      child: const Icon(Icons.person, size: 50, color: Colors.teal),
                    ),
                    Text("USER LOGIN ",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
                    SizedBox(height: 30,),
                    Custom_button.input(
                      controller: name,
                      height: 55,
                      width: 300,
                      color: Colors.white,
                      inputText: "Enter your name",
                    ),
                    Custom_button.input(
                      controller: email,
                      height: 55,
                      width: 300,
                      color: Colors.white,
                      inputText: "Enter your Email",
                    ),
                    Custom_button.input(
                      controller: password,
                      height: 55,
                      width: 300,
                      color: Colors.white,
                      inputText: "Enter your Password",
                    ),
                    SizedBox(height: 20,),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomePage()));
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(200, 60),
                        backgroundColor: Colors.green
                      ),
                      child: const Text("Click Me"),
                    )

                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
