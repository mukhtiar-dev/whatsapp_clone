// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/components/elevatedbutton.dart';
import 'package:whatsapp/components/textfield.dart';
import 'package:whatsapp/controllers/name_controoler.dart';

class UpdateNameScreen extends StatefulWidget {
  const UpdateNameScreen({super.key});

  @override
  State<UpdateNameScreen> createState() => _UpdateNameScreenState();
}

class _UpdateNameScreenState extends State<UpdateNameScreen> {
  final NameController _nameController = Get.put(NameController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "name".tr,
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
                  hinttxt: "name".tr,
                  labletxt: "lable_name".tr,
                  textEditingController: _nameController.nameEditingController,
                  showCounter: true,
                  maxlenghth: 20),
              const SizedBox(
                height: 30,
              ),
              Text(
                "name_info".tr,
                style: const TextStyle(
                  fontSize: 13,
                ),
                // textAlign: TextAlign.center,
              ),
              const Spacer(),
              MyButton(
                  onpressed: () {
                    _nameController.updatName();
                  },
                  text: "save_name_or_pass".tr)
            ],
          ),
        ),
      ),
    );
  }
}
