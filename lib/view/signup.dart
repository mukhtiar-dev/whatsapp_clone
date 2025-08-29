import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/components/elevatedbutton.dart';
import 'package:whatsapp/components/textfield.dart';
import 'package:whatsapp/controllers/signup_controller.dart';
import 'package:whatsapp/routes/app_routes.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final SignUpController _signUpController = Get.put(SignUpController());
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        height: height,
        width: width,
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [
            Colors.blue,
            Colors.pink,
          ], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: height * 0.2,
                ),
                const Text(
                  "Sign Up to chat App",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 23),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                const Text(
                  "Welcome to chatApp! Sign up using your social account or email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.facebook,
                      color: Colors.white,
                      size: 40,
                    ),
                    SizedBox(
                      width: width * 0.03,
                    ),
                    const Icon(
                      Icons.email,
                      size: 40,
                      color: Colors.white,
                    ),
                    SizedBox(
                      width: width * 0.03,
                    ),
                    const Icon(
                      Icons.tiktok,
                      size: 40,
                      color: Colors.white,
                    )
                  ],
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      height: height * 0.005,
                      width: width * 0.4,
                      color: Colors.white,
                    ),
                    const Text(
                      "Or",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17),
                    ),
                    Container(
                      height: height * 0.005,
                      width: width * 0.4,
                      color: Colors.white,
                    ),
                  ],
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                Mytextformfield(
                  textInputType: TextInputType.emailAddress,
                  hinttxt: "name",
                  labletxt: "Enter name",
                  textEditingController: _signUpController.namecontroller,
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                Mytextformfield(
                  textInputType: TextInputType.emailAddress,
                  hinttxt: "Email",
                  labletxt: "Enter Email",
                  textEditingController: _signUpController.emailcontroller,
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                Mytextformfield(
                  hinttxt: "Password",
                  labletxt: "Enter Password",
                  textEditingController: _signUpController.passcontroller,
                ),
                SizedBox(
                  height: height * 0.03,
                ),
                MyButton(
                    onpressed: () {
                      _signUpController.signUP();
                    },
                    text: "Sign Up"),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account?",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextButton(
                        onPressed: () {
                          Get.toNamed(AppRoutes.login);
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 17),
                        ))
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
