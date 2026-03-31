import 'package:flutter/material.dart';
import 'package:test_app/screens/second_screen.dart';

class NextPage extends StatefulWidget {
  const NextPage({super.key});

  @override
  State<NextPage> createState() => _NextPageState();
}

class _NextPageState extends State<NextPage> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white),
                onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Screen2()));
                  },
                child: Text('Next', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,))
                );
  }
}