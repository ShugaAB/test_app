import 'package:flutter/material.dart';

class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Center(child: Text('quizapp'.toUpperCase(), style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,))),
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image(image: AssetImage("images/quiz.png"), 
              height: 150,
              width: double.infinity),
              ListTile(
                leading: Text("3.", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                title: Text(' Which major university is located in Uyo and won the 2025 All-Nigeria Universities Debating Championship Quiz Category? ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              )
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){  
                    print("Correct!");
                  },
                  child: Text('Akwa Ibom State University (AKSU)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('The University of Uyo (UNIUYO)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('Heritage Polytechnic', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('Ritman University', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ), 
              SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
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