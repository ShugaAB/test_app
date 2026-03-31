

import 'package:flutter/material.dart';
import 'package:test_app/screens/next_button.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _resultMessage = '';

  // The function executed when button is pressed
  void _handleButtonPressed() {
    // setState updates UI
    setState(() {
      _resultMessage = 'CORRECT!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                 style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey,foregroundColor: Colors.white),
                onPressed: _handleButtonPressed, //
                child: const Text('Akwa Ibom', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ),
            ),
           // SizedBox(height: 80,),
            Text(_resultMessage, style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),),
          SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('Ondo', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('Abia', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white),
                  onPressed: (){}, 
                  child: Text('Ilorin', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                ),
              ), 
              SizedBox(height: 40),
                NextPage(),
          ],
        ),
      ),
    );
  }
}
