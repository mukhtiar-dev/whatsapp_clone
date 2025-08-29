// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsapp/components/snackbar.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Column(
        children: [
          ListTile(
            leading: const Hero(
              tag: "mazari",
              child: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage("images/mazari.jpg"),
              ),
            ),
            title: Text(StaticData.model!.name ?? "Baloch"),
            subtitle: const Text("+92311223344"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    Get.updateLocale(const Locale("en", "US"));
                  },
                  child: Icon(
                    Icons.qr_code,
                    color: Theme.of(context).iconTheme.color,
                  ),
                ),
                const SizedBox(
                  width: 15,
                ),
                InkWell(
                  onTap: () {
                    Get.updateLocale(const Locale("ur", "PK"));
                  },
                  child: Icon(
                    Icons.arrow_drop_down_circle_outlined,
                    color: Theme.of(context).iconTheme.color,
                  ),
                )
              ],
            ),
            onTap: () {
              Get.toNamed(AppRoutes.profile);
            },
          ),
          const Divider(),
          settingOption(
            context: context,
            icon: Icons.key,
            title: "account_title".tr,
            subtitle: "account_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.lock,
            title: "privacy_title".tr,
            subtitle: "privacy_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.sentiment_satisfied_alt_outlined,
            title: "avatar_title".tr,
            subtitle: "avatar_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.contact_page_outlined,
            title: "lists_title".tr,
            subtitle: "lists_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.key,
            title: "chats_title".tr,
            subtitle: "chats_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.chat,
            title: "broadcast_title".tr,
            subtitle: "broadcast_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.notifications_outlined,
            title: "notifications_title".tr,
            subtitle: "notifications_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.contactless_outlined,
            title: "storage_title".tr,
            subtitle: "storage_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.public_outlined,
            title: "language_title".tr,
            subtitle: "language_subtitle".tr,
            ontap: () {},
          ),
          settingOption(
            context: context,
            icon: Icons.logout_outlined,
            iconColor: Colors.red,
            title: "logout_title".tr,
            subtitle: "logout_subtitle".tr,
            ontap: () async {
              SharedPreferences preferences =
                  await SharedPreferences.getInstance();
              await FirebaseAuth.instance.signOut();
              preferences.clear();
              Get.offAllNamed(AppRoutes.login);
              mysnackbar("Logout successfully");
            },
          ),
        ],
      )),
    );
  }

  Widget settingOption(
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback ontap,
      Color? iconColor,
      required BuildContext context}) {
    return Tooltip(
      message: title,
      child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.transparent,
            child: Icon(
              icon,
              color: iconColor ?? Theme.of(context).iconTheme.color,
            ),
          ),
          title: Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          subtitle: Text(
            subtitle,
            style:
                Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
          onTap: ontap),
    );
  }
}
