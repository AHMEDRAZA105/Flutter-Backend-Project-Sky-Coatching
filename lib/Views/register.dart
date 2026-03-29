// import 'firebase_options.dart';
// import 'package:bsackend_project/Service/auth.dart';
// import 'package:flutter/material.dart';
// class Register extends StatefulWidget {
//   const Register({super.key});
//
//   @override
//   State<Register> createState() => _RegisterState();
// }
//
// class _RegisterState extends State<Register> {
//   TextEditingController nameController = TextEditingController();
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passwordController = TextEditingController();
//   TextEditingController cpasswordController = TextEditingController();
//   TextEditingController addressController = TextEditingController();
//   bool isloading = false;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Register"),
//       ),
//       body: Column(
//         children:[
//           TextField(controller: nameController,),
//           TextField(controller: emailController,),
//           TextField(controller: passwordController,),
//           TextField(controller: cpasswordController,),
//           TextField(controller: addressController,),
//           isloading?Center(child: CircularProgressIndicator())
//               : ElevatedButton(onPressed: ()async{
//                 await AuthService().registerUser(
//                   email: emailController.text,
//                   password: passwordController.text
//                 ).then((value)async{
//                   await UserService().creeateUser(
//                     UserModel(
//                       docId: value.uid,
//                       categoryName : categoryName.text,
//                       //image:
//                       createdAt: DateTime.now().millisecondsSinceEpoch.toString(),
//
//
//                     )
//                   ).then((val)
//                   {
//                     isloading = false;
//                     setState(() {
//
//                     });
//                     showDialog(context: context, builder: (BuildContext context){
//                       return
//                           AlertDialog(
//                             content: Text("Registered Successfully"),
//                             actions: [
//                               TextButton(onPressed: (){
//                                 Navigator.pop(context);
//                               }, child: Text("Okay"))
//                             ],
//                           );
//                     },);
//
//                   }
//                   );
//                 });
//           },catch(e){
//                 isloading = false;
//                 setState(() {
//
//                 });
//                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toStringShort())));
//     }
//               child: Text("Register"))
//         ],
//       ),
//     );
//   }
// }
//
