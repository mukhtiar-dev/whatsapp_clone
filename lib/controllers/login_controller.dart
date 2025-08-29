import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsapp/components/snackbar.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/models/user_model.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/auth_services.dart';

class LoginController extends GetxController {
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();

  // RxBool isloading = false.obs;
  Future<void> userLogin() async {
    // isloading.value = true;
    AuthServices()
        .login(email: emailcontroller.text, password: passcontroller.text);
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("mukhtiarusers")
        .where("email", isEqualTo: emailcontroller.text)
        .where("password", isEqualTo: passcontroller.text)
        .get();

    if (snapshot.docs.isEmpty) {
      // mysnackbar("Name or password is incorrect!",
      //     bgColor: Colors.red, seconds: 2);
//  isloading.value = false;
      return;
    } else {
      Usermodel model =
          Usermodel.fromMap(snapshot.docs[0].data() as Map<String, dynamic>);

      StaticData.model = model;
      if (model.uid != null) {
        StaticData.prefId = model.uid;
        getDataSharepref(model.uid!);
      }
      Get.offAllNamed(AppRoutes.navBar);

      mysnackbar("Succefully logged in ${emailcontroller.text}!");
      emailcontroller.clear();
      passcontroller.clear();
      // isloading.value = false;
    }
  }

  @override
  void onClose() {
    emailcontroller.dispose();
    passcontroller.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    emailcontroller = TextEditingController(text: "mukhtiar@gmail.com");
    passcontroller = TextEditingController(text: "112233");
    super.onInit();
  }

  getDataSharepref(String id) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString("userId", id);
  }
}
