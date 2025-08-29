import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:whatsapp/models/friend_model.dart';
import 'package:whatsapp/models/staticdata.dart';

class FriendController extends GetxController {
  RxList<FriendModel> allfriends = <FriendModel>[].obs;
  getallfriends() async {
    allfriends.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("mukhtiarfriends")
        .where("userId", isEqualTo: StaticData.model!.uid)
        .get();
    for (var user in snapshot.docs) {
      FriendModel model =
          FriendModel.fromMap(user.data() as Map<String, dynamic>);

      allfriends.add(model);
     
    }
  }

  @override
  void onInit() {
    getallfriends();
    super.onInit();
  }
}
