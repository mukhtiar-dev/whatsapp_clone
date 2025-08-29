import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:whatsapp/components/snackbar.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/models/user_model.dart';

class NameController extends GetxController {
  final TextEditingController nameEditingController = TextEditingController();
  RxString oldName = "".obs;
  void updatName() async {
    RxString newName = nameEditingController.text.trim().obs;
    if (newName.trim().isEmpty) {
      nameEditingController.clear();
      mysnackbar("name_required".tr);
      return;
    }
    if (newName.value == oldName.value) {
      mysnackbar("already_exist_name".tr);
      return;
    } else {
      await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .doc(StaticData.model!.uid)
          .update({"name": newName.value});
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .where("uid", isEqualTo: StaticData.model!.uid)
          .get();
      if (snapshot.docs.isNotEmpty) {
        Usermodel model =
            Usermodel.fromMap(snapshot.docs[0].data() as Map<String, dynamic>);
        StaticData.model = model;

        Get.back();
        mysnackbar("name_updated".tr);

        nameEditingController.clear();
      }
    }
  }

  @override
  void onInit() {
    oldName.value = StaticData.model?.name ?? "";
    nameEditingController.text = oldName.value;
    super.onInit();
  }
}
