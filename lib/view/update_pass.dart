// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/widgets/elevatedbutton.dart';
import 'package:whatsapp/widgets/textfield.dart';
import 'package:whatsapp/controllers/pass_controller.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final PasswordController _passwordController = Get.put(PasswordController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "pass".tr,
          ),
          toolbarHeight: 50,
          elevation: 0,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              Mytextformfield(
                hinttxt: "pass".tr,
                // labletxt: "cur_pass_lable".tr,
                textEditingController: _passwordController.oldPassController,
              ),
              const SizedBox(
                height: 20,
              ),
              Mytextformfield(
                hinttxt: "pass".tr,
                // labletxt: "new_pass_lable".tr,
                textEditingController: _passwordController.newPassController,
              ),
              const SizedBox(
                height: 20,
              ),
              Mytextformfield(
                hinttxt: "pass".tr,
                // labletxt: "conf_pass_lable".tr,
                textEditingController:
                    _passwordController.confirmPassController,
              ),
              const SizedBox(
                height: 30,
              ),
              Text(
                "pass_info".tr,
                style: const TextStyle(
                  fontSize: 13,
                ),
                // textAlign: TextAlign.center,
              ),
              const Spacer(),
              MyButton(
                  onpressed: () {
                    _passwordController.updatePass();
                  },
                  text: "save_name_or_pass".tr)
            ],
          ),
        ),
      ),
    );
  }
}
