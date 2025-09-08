import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/controllers/friend_controoler.dart';
import 'package:whatsapp/widgets/chat_user_card.dart';

class AllFriendsScreen extends StatefulWidget {
  const AllFriendsScreen({super.key});

  @override
  State<AllFriendsScreen> createState() => _AllFriendsScreenState();
}

class _AllFriendsScreenState extends State<AllFriendsScreen> {
  final FriendController _friendController = Get.put(FriendController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Obx(
      () {
        return _friendController.allfriends.isEmpty
            ? Center(
                child: Text("no_frnd".tr),
              )
            : ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: _friendController.allfriends.length,
                itemBuilder: (context, index) {
                  return ChatUserCard(
                    index: index,
                  );
                },
              );
      },
    ));
  }
}
