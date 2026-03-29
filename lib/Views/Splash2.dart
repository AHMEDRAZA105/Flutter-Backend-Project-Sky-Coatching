import 'package:flutter/material.dart';

import '../Service/splash_services2.dart';
class Splash2 extends StatefulWidget {
  const Splash2 ({super.key});

  @override
  State<Splash2> createState() => _Splash2State();
}

class _Splash2State extends State<Splash2> {
  splash Splash = splash();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Splash.islogin2(context);


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Splash Screen 2",
        style: TextStyle(
          fontSize: 20,
        ),
        ),
      ),
    );
  }
}

