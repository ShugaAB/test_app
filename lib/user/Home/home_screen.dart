import 'package:flutter/material.dart';
import 'package:test_app/screens/next_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:test_app/user/auth/screen/login.dart';
import 'package:test_app/user/auth/service/auth_service.dart';

AuthMethod authMethod = AuthMethod();

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  String first = 'Akwa Ibom';
  String second = 'Ondo';
  String third = 'Abia';
  String fourth = 'Ilorin';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Image(image: AssetImage("images/quiz.png")),
       // backgroundColor: Colors.purple,
       // title: Center(child: Text('quizapp'.toUpperCase(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,))),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Image(image: AssetImage("images/quiz.png"), 
              // height: 150,
              // width: double.infinity,
              
              // fit: BoxFit.contain),
              ListTile(
                leading: Text("1.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                title: Text('Uyo is the capital of which city? ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple,
                          foregroundColor: Colors.white),
                        onPressed: (){
                        setState(() {
                          first = "You are correct!";
                        });},
                        child: Text(first, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white),
                    onPressed: (){
                      setState(() {
                        second = 'Wrong';
                      });
                    }, 
                    child: Text(second, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white),
                    onPressed: (){
                      third = 'Wrong';
                    }, 
                    child: Text(third, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      foregroundColor: Colors.white),
                    onPressed: (){
                      setState(() {
                        fourth = 'Wrong';
                      });
                    }, 
                    child: Text(fourth, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                  ),
                ),
              ), 
              SizedBox(height: 40),
                NextPage(),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ButtonStyle(
                  ),
                  onPressed: (){
                    authMethod.signOut();
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
                  }, 
                  child: Text('Logout')),
            ],
          ),
        )
    );
  }
}

