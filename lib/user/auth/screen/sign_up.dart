import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:test_app/user/auth/screen/button.dart';
import 'package:test_app/user/auth/screen/login.dart';
import 'package:test_app/user/auth/service/auth_provider.dart';
import 'package:test_app/user/auth/service/auth_service.dart';
//import 'package:test_app/screens/login.dart';
//import 'package:test_app/screens/second_screen.dart';

class SignUpPage extends ConsumerStatefulWidget {
  const SignUpPage({super.key});

  @override
  ConsumerState<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends ConsumerState<SignUpPage> {
  bool isChecked = false;

  bool isPasswordHidden = true;
  bool isconfirmPasswordHidden = true;


  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  String passwordError = "";
  String confirmPasswordError = "";

  void _validatePasswords() {
  setState(() {
    passwordError = passwordController.text.isEmpty
        ? "Password cannot be empty"
        : "";

    confirmPasswordError = confirmPasswordController.text != passwordController.text
    ? "Passwords do not match"
    : "";
  });
}
  @override
  Widget build(BuildContext context) {
    
    final formState = ref.watch(authFormProvider);
    final formNotifier = ref.read(authFormProvider.notifier);
    final authMethod = ref.read(authMethodProvider);

    void signup() async {
      formNotifier.setLoading(true);

      final res = await authMethod.signupUser(
        email: formState.email,
        password: formState.password,
        name: formState.name,
      );
      formNotifier.setLoading(false);

      if(res == 'success'){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
        mySnackBar(
          message: "Signup successful. Now turn to login",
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
        //appBar: AppBar(),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: height/3,
                    width: double.maxFinite,
                    decoration: BoxDecoration(),
                    child: Image.asset("images/login.png")),
                              
                  Text("Sign Up", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black, fontSize: 30),),
                    
                    SizedBox(height: 10),
                    TextField(
                      keyboardType: TextInputType.text,
                      onChanged: (value)=>formNotifier.updateName(value),
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                errorText: formState.nameError,
                                hintText: 'Full Name',
                                filled: true,
                                fillColor: Colors.white,
                                hoverColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black12, width: 3),
                                  borderRadius: BorderRadius.circular(10)),
                                  focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.grey, width: 3),
                                  borderRadius: BorderRadius.circular(10)),
                                 ),
                                 style: TextStyle(),
                                 ),
                          SizedBox(height: 3),
                           TextField(
                              keyboardType: TextInputType.emailAddress,
                              onChanged: (value)=>formNotifier.updateEmail(value),
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                errorText: formState.emailError,
                                hintText: 'Email',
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
                                 style: TextStyle(),
                                 ),
                          SizedBox(height: 3),
                          TextField(
                              controller: passwordController,
                              obscureText: isPasswordHidden,
                              onChanged: (value){
                                formNotifier.updatePassword(value);
                              },
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(icon:Icon(
                                formState.isPasswordHidden ? Icons.visibility_off:Icons.visibility, 
                                size: 18.0, color: Colors.grey,),
                                onPressed: () => formNotifier.togglePasswordVisibility()),
                                errorText: formState.passwordError,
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
                                 style: TextStyle(),
                                 ),
                          SizedBox(height: 3),
                           TextField(
                              controller: confirmPasswordController,
                              obscureText: isconfirmPasswordHidden,
                              onChanged: (value){
                                //formNotifier.updatePassword(value);
                                 _validatePasswords();
                              },
                              keyboardType: TextInputType.visiblePassword,
                              textInputAction: TextInputAction.next,
                              decoration: InputDecoration(
                                suffixIcon: IconButton(icon:Icon(
                                isconfirmPasswordHidden ? Icons.visibility_off:Icons.visibility, 
                                size: 18.0, color: Colors.grey,),
                                onPressed: () => formNotifier.togglePasswordVisibility()),
                                errorText: confirmPasswordError.isEmpty ? null : confirmPasswordError,
                                hintText: 'Confirm password',
                                filled: true,
                                fillColor: Colors.white,
                                hoverColor: Colors.white,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.black12, width: 3),
                                  borderRadius: BorderRadius.circular(10)),
                                  focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.deepPurpleAccent, width: 3),
                                  borderRadius: BorderRadius.circular(10)), 
                                 ),
                                 style: TextStyle(),
                                 ),
                          SizedBox(height: 6),
                          Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Checkbox(
                                    value: isChecked, 
                                    onChanged: (bool? value){
                                      setState(() => isChecked = value!);
                                    }),
                                   Expanded(
                                    child: Text("By signing up, you agreed with our Terms of Service and Privacy Policy", style: TextStyle(color: Colors.black,fontSize: 13), softWrap: true, ))
                                ],
                            ),
              
                          SizedBox(height: 7),
                          formState.isLoading ? Center(child: CircularProgressIndicator()):
                          Button(
                            onTap: formState.isFormValid ? signup : null, 
                            buttonText: 'Sign Up'),    
                          
                          SizedBox(height:10),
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
                              Text("Already have an account?", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                              SizedBox(width: 4),
                              GestureDetector(
                                onTap: (){
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginScreen() ));
                                },
                                child: Text("Login", 
                                style: TextStyle(color: Colors.deepPurpleAccent, fontWeight: FontWeight.bold),),
                              )
                            ],
                          )
                ],
              ),
            ),
          )),
      ));
  }
}

void mySnackBar({required String message, required BuildContext context}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      duration: Duration(seconds: 2),
    ),
  );
}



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
//                       child: Text("Sign Up")),
 //   Padding(
                      // padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                      // child: Container(
                      //     height: 50,
                      //     width: double.infinity,
                      //     decoration: BoxDecoration(
                      //       borderRadius: BorderRadius.circular(10),
                      //       border: Border.all(width: 2, color: Colors.black12)),
                      //     child: 
                      //     TextButton(
                      //       style: ElevatedButton.styleFrom(
                      //         foregroundColor: Colors.white,
                      //       ),
                      //       onPressed: (){}, 
                      //       child: Row(mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //          IconButton(icon: FaIcon(FontAwesomeIcons.google),
                      //          color: Colors.purple, 
                      //          hoverColor: Colors.white,
                      //          highlightColor: Colors.white,
                      //           onPressed: () {}),
                      //           Text('Sign in with Google', style: TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.w300),),
                      //         ],
                      //       )),
                      //   ),
                      // ),