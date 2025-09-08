import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:whatsapp/models/friend_model.dart';
import 'package:whatsapp/models/req_model.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/widgets/snackbar.dart';

class RequestScreen extends StatefulWidget {
  const RequestScreen({super.key});

  @override
  State<RequestScreen> createState() => _RequestScreenState();
}

class _RequestScreenState extends State<RequestScreen> {
  List<RequestModel> allRequests = [];
  void getAllRequest() async {
    allRequests.clear();
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("mukhtiarRequests")
        .where("reciverId", isEqualTo: StaticData.model!.uid)
        .get();
    for (var user in snapshot.docs) {
      RequestModel model =
          RequestModel.fromMap(user.data() as Map<String, dynamic>);
      setState(() {
        allRequests.add(model);
      });
    }
  }

  @override
  void initState() {
    getAllRequest();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("request_title".tr),
        ),
        body: allRequests.isEmpty
            ? Center(
                child: Text("no_req".tr),
              )
            : ListView.builder(
                itemCount: allRequests.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(allRequests[index].senderName!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () {
                            var uid = const Uuid();
                            String freind1Id = uid.v4();
                            FriendModel model = FriendModel(
                                fiendId: allRequests[index].senderId,
                                fiendName: allRequests[index].senderName,
                                uid: freind1Id,
                                userProfileImg: "",
                                userId: allRequests[index].reciverId);
                            FirebaseFirestore.instance
                                .collection("mukhtiarfriends")
                                .doc(freind1Id)
                                .set(model.toMap());
                            String freind2Id = uid.v4();
                            FriendModel model2 = FriendModel(
                                fiendId: allRequests[index].reciverId,
                                fiendName: allRequests[index].reciverName,
                                uid: freind2Id,
                                userProfileImg: "",
                                userId: allRequests[index].senderId);
                            FirebaseFirestore.instance
                                .collection("mukhtiarfriends")
                                .doc(freind2Id)
                                .set(model2.toMap());
                            FirebaseFirestore.instance
                                .collection("mukhtiarRequests")
                                .doc(allRequests[index].requestId)
                                .delete();
                            setState(() {
                              allRequests.removeAt(index);
                            });
                          },
                          child: const Icon(
                            Icons.check,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(
                          width: 15,
                        ),
                        InkWell(
                          onTap: () async {
                            await FirebaseFirestore.instance
                                .collection("mukhtiarRequests")
                                .doc(allRequests[index].requestId)
                                .delete();
                            setState(() {
                              allRequests.removeAt(index);
                              mysnackbar("request deleted successfully!");
                            });
                          },
                          child: const Icon(
                            Icons.close,
                            color: Colors.red,
                          ),
                        )
                      ],
                    ),
                  );
                },
              ));
  }
}
