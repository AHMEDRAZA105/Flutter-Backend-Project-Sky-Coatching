import '../Widget/Round_Button.dart';
import 'firebase_options.dart';
import 'package:bsackend_project/Service/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
final passwordController = TextEditingController();
 @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
emailController.dispose();
passwordController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{
SystemNavigator.pop();
return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Login"),
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                          hintText: "Email",
                          helperText: "abd@gmail.com",
                          suffixIcon: Icon(Icons.email),
                          prefixIcon: Icon(Icons.login)
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                          hintText: "password must be strong",
                          helperText: "jk2@s.os23",
                          suffixIcon: Icon(Icons.password_rounded),
                          prefixIcon: Icon(Icons.remove_red_eye_sharp)
                      ),
                    ),


                  ],
                ),
              ),
              SizedBox(
                height: 30,
              ),
              RoundButton(
                title: "Login",
                onTap: () {
                  if (_formKey.currentState!.validate()) {

                  }
                },

              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Dont have an account"),
                  TextButton(onPressed: () {}, child: Text("Sign Up"))
                ],
              ),
            ],
          ),


        ),
      ),

    );
  }
 }
