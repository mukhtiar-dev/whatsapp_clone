import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 50,
          title: Text(
            "profile_title".tr,
          ),
          elevation: 0.5,
        ),
        body: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 20,
            ),
            const Hero(
              tag: "mazari",
              child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage("images/mazari.jpg"),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                "Edit",
                style: TextStyle(
                  color: Colors.green,
                ),
              ),
            ),
            buildProfileInfo(
              context: context,
              icon: Icons.person_outline_outlined,
              title: "name".tr,
              subtitle: StaticData.model!.name!,
              ontap: () {
                Get.toNamed(AppRoutes.updateName);
              },
            ),
            buildProfileInfo(
                context: context,
                icon: Icons.password,
                title: "pass_title".tr,
                subtitle: "pass_subtitle".tr,
                ontap: () {
                  Get.toNamed(AppRoutes.updatePass);
                }),
            buildProfileInfo(
              context: context,
              icon: Icons.phone_outlined,
              title: "phone".tr,
              subtitle: "+92311223344",
              ontap: () {},
            ),
            buildProfileInfo(
              context: context,
              icon: Icons.link_outlined,
              title: "title_links".tr,
              subtitle: "subtitle_links".tr,
              ontap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProfileInfo(
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback ontap,
      required BuildContext context}) {
    return ListTile(
        leading: CircleAvatar(
            backgroundColor: Colors.transparent,
            child: Icon(
              icon,
              color: Theme.of(context).iconTheme.color,
            )),
        title: Text(title),
        subtitle: Text(subtitle),
        onTap: ontap);
  }
}
