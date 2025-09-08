import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:whatsapp/widgets/snackbar.dart';
import 'package:whatsapp/models/user_model.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/auth_services.dart';

class SignUpController extends GetxController{
  
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
   Future<void> signUP() async {
      await AuthServices().registration(
          email: emailcontroller.text, password: passcontroller.text);
      var uid = const Uuid();
      String userId = uid.v4();
      Usermodel model = Usermodel(
          email: emailcontroller.text,
          password: passcontroller.text,
          name: namecontroller.text,
          uid: userId,userProfileImg: "");
      await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .doc(userId)
          .set(model.toMap());
      Get.toNamed(AppRoutes.login);
      emailcontroller.clear();
      namecontroller.clear();
      passcontroller.clear();
      mysnackbar("Account Created Successfully");
    }

  
}