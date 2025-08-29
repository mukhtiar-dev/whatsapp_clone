import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/controllers/friend_controoler.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';

class AllFriendsScreen extends StatefulWidget {
  const AllFriendsScreen({super.key});

  @override
  State<AllFriendsScreen> createState() => _AllFriendsScreenState();
}

class _AllFriendsScreenState extends State<AllFriendsScreen> {
  final FriendController _friendController = Get.put(FriendController());

  String chatRoomId(String user1, String user2) {
    if (user1[0].toLowerCase().codeUnits[0] >
        user2.toLowerCase().codeUnits[0]) {
      return "$user1$user2";
    } else {
      return "$user2$user1";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Obx(
      () {
        return _friendController.allfriends.isEmpty
            ? Center(
                child: Text("no_frnd".tr),
              )
            : ListView.builder(
                itemCount: _friendController.allfriends.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(_friendController.allfriends[index].fiendName!),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.chat,
                          color: Colors.blue,
                        )
                      ],
                    ),
                    onTap: () {
                      String chatId = chatRoomId(StaticData.model!.uid!,
                          _friendController.allfriends[index].fiendId!);
                      Get.toNamed(
                        AppRoutes.chat,
                        arguments: {
                          "username":
                              _friendController.allfriends[index].fiendName,
                          "chatroomId": chatId,
                        },
                      );
                    },
                  );
                },
              );
      },
    ));
  }
}
