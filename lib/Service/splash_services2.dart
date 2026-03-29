import 'dart:async';

import 'package:flutter/material.dart';

import '../Views/Login2.dart';
class splash{
  void islogin2(BuildContext context){
Timer(
  const Duration(seconds: 4),()=> Navigator.push(context, MaterialPageRoute(builder: (context)=>Login2()))
);

  }
}