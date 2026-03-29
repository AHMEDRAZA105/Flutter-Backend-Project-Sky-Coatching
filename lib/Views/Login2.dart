import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
class Login2 extends StatefulWidget {
  const Login2({super.key});

  @override
  State<Login2> createState() => _Login2State();
}

class _Login2State extends State<Login2> {
  final _formkey = GlobalKey<FormState>();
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
    return  WillPopScope(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Login Screen 2"),
          centerTitle: true,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
            children: [
              Form(
        key: _formkey,
        child: Column(
          children: [
            TextFormField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "abc@gmail.com",
                helperText: "email must be valid",
                suffixIcon: Icon(Icons.mail_outline_outlined),
                prefixIcon: Icon(Icons.contact_mail),
              ),
            ),
            SizedBox(
              height: 50,
            ),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                hintText: "Password must be strong",
                helperText: "m_jf23@kf084",
                prefixIcon: Icon(Icons.password_rounded),
                suffixIcon: Icon(Icons.remove_red_eye_outlined),


              ),
            ),
          ],

        )
      )
          ],
        ),
        ),
      ),
      onWillPop: ()async{
      SystemNavigator.pop();
      return true;
    },
    );
  }
}
