// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/controllers/all_user_controller.dart';

class AllUserSCreen extends StatefulWidget {
  const AllUserSCreen({super.key});

  @override
  State<AllUserSCreen> createState() => _AllUserSCreenState();
}

class _AllUserSCreenState extends State<AllUserSCreen> {
  final AllUsersControoler _allUsersControoler = Get.put(AllUsersControoler());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return _allUsersControoler.allUsers.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: _allUsersControoler.allUsers.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),
                    title: Text(
                      _allUsersControoler.allUsers[index].name!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(_allUsersControoler.allUsers[index].email!),
                    trailing: InkWell(
                        onTap: () {
                          _allUsersControoler.sendrequest(index);
                        },
                        child: const Icon(Icons.add)),
                  );
                },
              );
      },
    );
  }
}
