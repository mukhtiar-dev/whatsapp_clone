import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/controllers/friend_controoler.dart';
import 'package:whatsapp/controllers/profile_imge_controller.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';

class ChatUserCard extends StatefulWidget {
  final int index;
  const ChatUserCard({super.key, required this.index});

  @override
  State<ChatUserCard> createState() => _ChatUserCardState();
}

class _ChatUserCardState extends State<ChatUserCard> {
  final FriendController _friendController = Get.put(FriendController());
  final ProfileImgController _profileImgController =
      Get.put(ProfileImgController());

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
    return Card(
      margin: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      // color: Colors.blue.shade50,
      elevation: 0.5,
      child: ListTile(
        leading: Obx(
          () {
            final imgUrl = _profileImgController.profileUrl.value;
            return CircleAvatar(
              backgroundImage:
                  (_friendController.allfriends[widget.index].userProfileImg !=
                              null &&
                          _friendController.allfriends[widget.index]
                              .userProfileImg!.isNotEmpty)
                      ? NetworkImage(_friendController
                          .allfriends[widget.index].userProfileImg!)
                      : null,
              child:
                  (_friendController.allfriends[widget.index].userProfileImg ==
                              null ||
                          _friendController
                              .allfriends[widget.index].userProfileImg!.isEmpty)
                      ? const Icon(CupertinoIcons.person)
                      : null,
              // backgroundImage: imgUrl != null && imgUrl.isNotEmpty
              //     ? NetworkImage(imgUrl)
              //     : null,
              // child: imgUrl == null ? const Icon(CupertinoIcons.person) : null,
            );

//  CircleAvatar(
            // radius: 25,
            // backgroundImage: (_friendController.allfriends[widget.index].userProfileImg != null &&
            //                  _friendController.allfriends[widget.index].userProfileImg!.isNotEmpty)
            //     ? NetworkImage(_friendController.allfriends[widget.index].userProfileImg!)
            //     : null,
            // child: (_friendController.allfriends[widget.index].userProfileImg == null ||
            //        _friendController.allfriends[widget.index].userProfileImg!.isEmpty)
            //     ? const Icon(CupertinoIcons.person)
            //     : null,
// ),
          },
        ),
        title: Text(_friendController.allfriends[widget.index].fiendName!),
        subtitle: const Text("user last message"),
        trailing: const Text(
          "12:00 PM",
          style: TextStyle(color: Colors.black54),
        ),
        onTap: () {
          String chatId = chatRoomId(StaticData.model!.uid!,
              _friendController.allfriends[widget.index].fiendId!);
          Get.toNamed(
            AppRoutes.chat,
            arguments: {
              "username": _friendController.allfriends[widget.index].fiendName,
              "chatroomId": chatId,
            },
          );
        },
      ),
    );
  }
}
