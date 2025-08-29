// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:whatsapp/components/elevatedbutton.dart';
// import 'package:whatsapp/components/textfield.dart';
// import 'package:whatsapp/controllers/login_controller.dart';
// import 'package:whatsapp/routes/app_routes.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final LoginController _loginController = Get.put(LoginController());

//   @override
//   Widget build(BuildContext context) {
//     double height = MediaQuery.of(context).size.height;
//     double width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       body: Container(
//         height: height,
//         width: width,
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(colors: [
//             Colors.blue,
//             Colors.pink,
//           ], begin: Alignment.topLeft, end: Alignment.bottomRight),
//         ),
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 SizedBox(
//                   height: height * 0.2,
//                 ),
//                 const Text(
//                   "Login to chat App",
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 23),
//                 ),
//                 SizedBox(
//                   height: height * 0.01,
//                 ),
//                 const Text(
//                   "Welcome to chatApp! Login using your social\naccount or email",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(
//                   height: height * 0.02,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.facebook,
//                       color: Colors.white,
//                       size: 40,
//                     ),
//                     SizedBox(
//                       width: width * 0.03,
//                     ),
//                     const Icon(
//                       Icons.email,
//                       size: 40,
//                       color: Colors.white,
//                     ),
//                     SizedBox(
//                       width: width * 0.03,
//                     ),
//                     const Icon(
//                       Icons.tiktok,
//                       size: 40,
//                       color: Colors.white,
//                     )
//                   ],
//                 ),
//                 SizedBox(
//                   height: height * 0.03,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Container(
//                       height: height * 0.005,
//                       width: width * 0.4,
//                       color: Colors.white,
//                     ),
//                     const Text(
//                       "Or",
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 17),
//                     ),
//                     Container(
//                       height: height * 0.005,
//                       width: width * 0.4,
//                       color: Colors.white,
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: height * 0.03,
//                 ),
//                 Mytextformfield(
//                   textInputType: TextInputType.emailAddress,
//                   hinttxt: "Email",
//                   labletxt: "Enter Email",
//                   textEditingController: _loginController.emailcontroller,
//                 ),
//                 SizedBox(
//                   height: height * 0.03,
//                 ),
//                 Mytextformfield(
//                   hinttxt: "Password",
//                   labletxt: "Enter Password",
//                   textEditingController: _loginController.passcontroller,
//                 ),
//                 SizedBox(
//                   height: height * 0.03,
//                 ),
//                 MyButton(
//                     onpressed: () async {
//                       _loginController.userLogin();
//                     },
//                     text: "Login"),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text(
//                       "Don't have an account?",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     TextButton(
//                         onPressed: () {
//                           Get.toNamed(AppRoutes.signUp);
//                         },
//                         child: const Text(
//                           "Sign Up",
//                           style: TextStyle(
//                               fontWeight: FontWeight.bold, fontSize: 17),
//                         ))
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/components/elevatedbutton.dart';
import 'package:whatsapp/components/textfield.dart';
import 'package:whatsapp/controllers/login_controller.dart';
import 'package:whatsapp/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final loginController = Get.put(LoginController());

  @override
  void initState() {
    super.initState();

    // controller setup
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    // fade-in effect
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    // slide-up effect
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    // start animation jab page load ho
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final LoginController _loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.2),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Text(
                    "Login to chat App",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 23),
                  ),
                ),
                SizedBox(height: height * 0.01),
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Text(
                    "Welcome to chatApp! Login using your social\naccount or email",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: height * 0.03),
                SlideTransition(
                  position: _slideAnimation,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.facebook, color: Colors.white, size: 40),
                      SizedBox(width: 20),
                      Icon(Icons.email, size: 40, color: Colors.white),
                      SizedBox(width: 20),
                      Icon(Icons.tiktok, size: 40, color: Colors.white),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.03),
                SlideTransition(
                  position: _slideAnimation,
                  child: Column(
                    children: [
                      Mytextformfield(
                        textInputType: TextInputType.emailAddress,
                        hinttxt: "Email",
                        labletxt: "Enter Email",
                        textEditingController: _loginController.emailcontroller,
                      ),
                      SizedBox(height: height * 0.03),
                      Mytextformfield(
                        hinttxt: "Password",
                        labletxt: "Enter Password",
                        textEditingController: _loginController.passcontroller,
                      ),
                      SizedBox(height: height * 0.03),
                      MyButton(
                        onpressed: () {
                          _loginController.userLogin();
                        },
                        text: "Login",
                      )
                    ],
                  ),
                ),
                SizedBox(height: height * 0.02),
                SlideTransition(
                  position: _slideAnimation,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.signUp);
                        },
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 17),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
