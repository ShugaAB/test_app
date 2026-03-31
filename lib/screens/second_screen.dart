import 'package:flutter/material.dart';
import 'package:test_app/screens/third_screen.dart';

class Screen2 extends StatefulWidget {
  const Screen2({super.key});

  @override
  State<Screen2> createState() => _Screen2State();
}

class _Screen2State extends State<Screen2> {
  String first = 'Yoruba';
  String second = 'Efik';
  String third = 'Ibibio';
  String fourth = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Image(image: AssetImage("images/quiz.png")),
      //  backgroundColor: Colors.purple,
       // title: Center(child: Text('quizapp'.toUpperCase(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,))),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Image(image: AssetImage("images/quiz.png"), 
              // height: 150,
              // width: double.infinity),
              ListTile(
                leading: Text("2.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                title: Text('What is the primary indigenous language spoken in Uyo? ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){
                    setState(() {
                      first = 'Wrong';
                    });
                  },
                  child: Text(first, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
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
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){
                    third = 'You are correct!';
                  }, 
                  child: Text(third, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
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
              SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Screen3()));
                  }, 
                  child: Text('Next', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,))
                ),
            ],
          ),
        )
    );
  }
}

void corect(){
  print('Correct!');
}