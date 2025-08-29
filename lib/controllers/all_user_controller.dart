import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:whatsapp/components/snackbar.dart';
import 'package:whatsapp/models/req_model.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/models/user_model.dart';

class AllUsersControoler extends GetxController {
  RxList<Usermodel> allUsers = <Usermodel>[].obs;

  getAllUsers() async {
    allUsers.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("mukhtiarusers")
        .where("uid", isNotEqualTo: StaticData.model!.uid)
        .get();
    for (var user in snapshot.docs) {
      Usermodel model = Usermodel.fromMap(user.data() as Map<String, dynamic>);

      allUsers.add(model);
    }
  }

  @override
  void onInit() {
    getAllUsers();
    super.onInit();
  }

//request controller
  void sendrequest(int index) async {
    QuerySnapshot existing = await FirebaseFirestore.instance
        .collection("mukhtiarRequests")
        .where("senderId", isEqualTo: StaticData.model!.uid)
        .where("reciverId", isEqualTo: allUsers[index].uid)
        .where("status", isEqualTo: "pending")
        .get();
    if (existing.docs.isNotEmpty) {
      mysnackbar("Request is already pending");
      return;
    } else {
      var uid = const Uuid();
      String requestId = uid.v4();
      RequestModel model = RequestModel(
          senderName: StaticData.model!.name,
          senderId: StaticData.model!.uid,
          reciverName: allUsers[index].name,
          reciverId: allUsers[index].uid,
          requestId: requestId,
          status: "pending");
      await FirebaseFirestore.instance
          .collection("mukhtiarRequests")
          .doc(requestId)
          .set(model.toMap());
      mysnackbar("request sended successfully!");
    }
  }
}
