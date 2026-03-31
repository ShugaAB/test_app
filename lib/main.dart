import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user/auth/screen/login.dart';


Future<void> main() async { 
  WidgetsFlutterBinding.ensureInitialized(); // initialize firebase app
  await Firebase.initializeApp();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        title:  'Quiz App',
        initialRoute: '/',
        // routes: {
        //   '/login':(_) => LoginScreen(),
        //   '/signup': (_) => SignUpPage(),
        //   '/home': (_) => Screen1(),
        // },
        home: LoginScreen(),
      ),
    );
  }
}