import 'dart:async';

import 'package:flutter/material.dart';
import 'dart:async';

import '../Views/login.dart';
class splash{
void isLogin(BuildContext context){
Timer(
  const Duration(seconds: 3),()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen() ))
);

}

}
