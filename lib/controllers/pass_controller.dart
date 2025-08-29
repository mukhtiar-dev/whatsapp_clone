import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/components/snackbar.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/models/user_model.dart';

class PasswordController extends GetxController {
  final TextEditingController oldPassController = TextEditingController();
  final TextEditingController newPassController = TextEditingController();
  final TextEditingController confirmPassController = TextEditingController();
  RxString oldPass = "".obs;
  void updatePass() async {
    String newPass = newPassController.text.trim();
    String currentPass = oldPassController.text.trim();
    String confrmPass = confirmPassController.text.trim();
    if (newPass.isEmpty || confrmPass.isEmpty) {
      mysnackbar("fill_pass_fields".tr);
      return;
    }
    if (newPass != confrmPass) {
      mysnackbar("verify_pass".tr);
      return;
    }
    if (currentPass != StaticData.model!.password) {
      mysnackbar("chck_cur_pass".tr, bgColor: Colors.red);
      return;
    }
    if (newPass == StaticData.model!.password) {
      mysnackbar("same_pass".tr);
      return;
    } else {
      await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .doc(StaticData.model!.uid)
          .update({"password": newPass});
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .where("uid", isEqualTo: StaticData.model!.uid!)
          .get();
      if (snapshot.docs.isNotEmpty) {
        Usermodel model =
            Usermodel.fromMap(snapshot.docs[0].data() as Map<String, dynamic>);
        StaticData.model = model;
        Get.back();
        mysnackbar("pass_updated".tr);
        update();
        oldPassController.clear();
        newPassController.clear();
        confirmPassController.clear();
      }
    }
  }

  @override
  void onInit() {
    oldPass.value = StaticData.model!.password!;
    super.onInit();
  }

  @override
  void onClose() {
    oldPassController.dispose();
    newPassController.dispose();
    confirmPassController.dispose();
    super.onClose();
  }
}
