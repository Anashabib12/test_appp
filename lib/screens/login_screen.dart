// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:test_app/controllers/auth_controller.dart';

// class LoginScreen extends GetView<AuthController> {
//   static const routeName = 'login';
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
       
//           TextField(
//             controller: controller.emailController,
//             decoration: InputDecoration(hintText: 'email')),
//           SizedBox(height: 20),
//           TextField(controller: controller.passwordController, decoration: InputDecoration(hintText: 'password')),
//           SizedBox(height: 20),
//           ElevatedButton(onPressed: (){
//             controller.login();
//           }, child: Text('login'))
//         ],
//       ),
//     );
//   }
// }
