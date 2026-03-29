import 'package:bsackend_project/Service/splash_services.dart';
import 'package:flutter/material.dart';
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
splash Splash = splash();
@override
  void initState() {
    // TODO: implement initState
    super.initState();
Splash.isLogin(context);
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: Center(
child:
Text("Backend Project",
  style: TextStyle(
    fontSize: 30,
),
),
),
    );
  }
}
