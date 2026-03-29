// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';
// import 'package:bsackend_project/Service/auth.dart';
// import 'package:flutter/material.dart';
// class RestPassword extends StatefulWidget {
//   const RestPassword({super.key});
//
//   @override
//   State<RestPassword> createState() => _RestPasswordState();
// }
//
// class _RestPasswordState extends State<RestPassword> {
//   TextEditingController emailController = TextEditingController();
//   bool isloading = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//       title: Text("Forget Password"),
//       ),
//       body: Column(
//         children: [
//           TextField(
//             controller: emailController,
//
//           ),
//           isloading?  Center(child: CircularProgressIndicator(),)
//               :ElevatedButton(onPressed: ()async{
//                 try{
//                   isloading = true;
//                   setState(() {});
//                   await AuthService().resetPassword(
//                     emailController.text.toString()
//                   ).then(value){
//                     isloading = false;
//                     setState(() {});
//                     showDialog(context: context, builder: (BuildContext context){
//                       return AlertDialog(
//                         content: Text("Link Send Successfully"),
//                         actions[
//                           TextButton(onPressed: (){
//                             Navigator.pop(context);
//                           },child: Text("Okay"))
//                         ],
//                       );
//                     },
//              );
//                   }
//                    );
//                 }catch(e){
//                   isloading = false;
//                   setState((){});
//                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
//             }
//           }, child: Text("Send Link"))
//         ],
//       ),
//     );
//   }
// }
