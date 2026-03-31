//import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:test_app/screens/first_screen.dart';
import 'package:test_app/user/auth/screen/forgot_password_screen.dart';
import 'package:test_app/user/auth/screen/button.dart';
import 'package:test_app/user/auth/screen/sign_up.dart';
import 'package:test_app/user/auth/service/auth_provider.dart';
import 'package:test_app/user/auth/service/auth_service.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool isPasswordHidden = true;

  FocusNode emailFocus = FocusNode();
  FocusNode passwordFocus = FocusNode();

 // final GoogleSignIn _googleSignIn = GoogleSignIn();
  //final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    
    final formState = ref.watch(authFormProvider);
    final formNotifier = ref.read(authFormProvider.notifier);
    final authMethod = ref.read(authMethodProvider);

    void login() async {
      formNotifier.setLoading(true);

      final res = await authMethod.loginUser(
        email: formState.email,
        password: formState.password,
      );
      formNotifier.setLoading(false);

      if(res == 'success'){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Screen1()));
        mySnackBar(
          message: "Successful login",
          context: context,
          );
      } else {
        mySnackBar(message: res, context: context); 
      }
    }


    double height = MediaQuery.of(context).size.height;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: true,
          body:  SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ClipRRect(
                      //   borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
                      //   child:
                    Container(
                    height: height/3,
                    width: double.maxFinite,
                    decoration: BoxDecoration(),
                    child: Image.asset("images/login.png")),

                    Text("Login", 
                      style: TextStyle(color: Colors.black, 
                      fontSize: 40, fontWeight: FontWeight.bold),),
                      SizedBox(height: 10),

                     TextField(
                      onChanged: (value) => formNotifier.updateEmail(value),
                        focusNode: emailFocus,
                        onSubmitted: (value) => FocusScope.of(context).requestFocus(passwordFocus),
                       controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          errorText: formState.emailError,
                          suffixIcon: IconButton(icon:Icon(Icons.clear, 
                          size: 18.0, color: Colors.grey), 
                          onPressed: (){ emailController.clear();
                          }),
                          hintText: 'Email',
                          filled: true,
                          fillColor: Colors.white,
                          hoverColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black12, width: 3),
                            borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black12, width: 3),
                            borderRadius: BorderRadius.circular(10)),
                           ),
                           style: TextStyle(),
                           ),
                  
                    SizedBox(height: 10),

                    TextField(
                      onChanged: (value){
                                formNotifier.updatePassword(value);
                              },
                        focusNode: passwordFocus,
                        onSubmitted: (value) => FocusScope.of(context).unfocus(),
                        controller: passwordController,
                        obscureText: isPasswordHidden,
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          errorText: formState.passwordError,
                          suffixIcon:  IconButton(icon:Icon(
                            isPasswordHidden ? Icons.visibility_off:Icons.visibility, 
                            size: 18.0, color: Colors.grey,),
                            onPressed: () {setState(() {
                            isPasswordHidden = !isPasswordHidden;
                          });}),
                          hintText: 'Password',
                          filled: true,
                          fillColor: Colors.white,
                          hoverColor: Colors.white,
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black12, width: 3),
                            borderRadius: BorderRadius.circular(10)),
                            focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.purple, width: 3),
                            borderRadius: BorderRadius.circular(10)),
                           ),
                           ),
                   SizedBox(height: 6),
                     // Spacer(),
                     Align(
                      alignment: Alignment.centerRight,
                       child: GestureDetector(
                                onTap: (){
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ForgetPassword()));
                                },
                                child: Text("Forgot your password?", 
                                style: TextStyle(color: Colors.black),),
                              ),
                     ),
    
                    SizedBox(height: 20),
                    formState.isLoading ? Center(child: CircularProgressIndicator()):
                    Button(
                      onTap: formState.isFormValid ? login : null,
                      buttonText: 'Login'),

                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text("Or"),
                          ),
                          Expanded(child: Divider()),
                      ],
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              backgroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                            onPressed: (){}, 
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                               FaIcon(FontAwesomeIcons.google),
                               SizedBox(width: 10),
                                Text('Sign up with Google', style: TextStyle(color: Colors.black),),
                              ],
                            )),
                    SizedBox(height: 10),
                    Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            SizedBox(width: 4),
                            GestureDetector(
                              onTap: (){
                                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> SignUpPage()));
                              },
                              child: Text("Sign Up", 
                              style: TextStyle(color: Colors.deepPurpleAccent, fontWeight: FontWeight.bold),),
                            )
                          ],
                        )
                  ]),
            ),
          )
      ),
      )
    );
  }
 }

  // Center(
  //                              child: Container(
  //                               height: 150,
  //                               width: 200,
  //                               alignment: Alignment.center,
  //                               decoration: BoxDecoration(
  //                                 boxShadow: [BoxShadow(
  //                                   color:  Colors.deepPurple,
  //                                   blurRadius: 7,
  //                                   spreadRadius: 3,
  //                                   offset: Offset(3, 3),
  //                                 )],
  //                                 border: Border.all(width: 3, color: Colors.deepPurple),
  //                                 shape: BoxShape.circle,
  //                                 color: Colors.purple,
  //                                   image: DecorationImage(
  //                                     fit: BoxFit.fill,
  //                                     image: AssetImage("images/laptop-with-login-password-form-screen.jpg"))),
  //                              ),
  //                            ),

// Future <UserCredential> signInWithGoogle() async {
//   try {
//     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn(); 
//     if(googleUser == null) return null;

//     final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

//     final credential = GoogleAuthProvider.credential(
//       accessToken: googleAuth.accessToken;
//       idToken: googleAuth.idToken,
//     );

//     return await _auth.SignInWithCredential(credential);
//   } catch (e) {
//     print ("Google Sign in Error: $e");
//     return null;
//   }
// }


// ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         padding: EdgeInsets.symmetric(vertical: 16),
//                         backgroundColor: Colors.purple,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         )
//                       ),
//                       onPressed: (){
//                         Navigator.pushNamed(context, "/home");
//                       }, 
//                       child: Text("Login")), 



//Spacer()
// Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             style: ElevatedButton.styleFrom(
//                               foregroundColor: Colors.white
//                             ),
//                           onPressed: (){
//                             Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>ForgetPassword()));
//                           }, 
//                           child: Text("Forgot your password?", style: TextStyle(color: Colors.black))),
//                         ),
//5
// Center(
//           child: Text.rich(
//             TextSpan(
//               text: 'The',
//               children: [
//                 TextSpan(
//                   text: 'Quiz',
//                   style: TextStyle(fontSize: 50.0, fontWeight: FontWeight.bold),
//                 ),
//                 TextSpan(
//                   text: 'App',
//                   style: TextStyle(fontSize: 30.0, color: Colors.blue),
//                 )
//               ]
//             )
//             ),
//         )