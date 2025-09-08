// ignore_for_file: use_build_context_synchronously

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsapp/controllers/profile_imge_controller.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/widgets/snackbar.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final ProfileImgController _profileImgController =
      Get.put(ProfileImgController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 🔹 User Profile Header
            ListTile(
              leading: Hero(
                  tag: "mazari", // ✅ Hero animation ke liye tag
                  child: Obx(
                    () {
                      final imgUrl = _profileImgController.profileUrl.value ??
                          StaticData.model!.userProfileImg;

                      return CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.green.shade300,

                        /// ✅ Agar user ke paas profile image hai to show karo,
                        // / warna default placeholder
                        backgroundImage: imgUrl != null && imgUrl.isNotEmpty
                            ? NetworkImage(imgUrl)
                            : null,
                        child: imgUrl == null || imgUrl.isEmpty
                            ? const Icon(CupertinoIcons.person)
                            : null,

                        // (StaticData.model?.userProfileImg !=
                        //             null &&
                        //         StaticData.model!.userProfileImg!.isNotEmpty)
                        //     ? CachedNetworkImageProvider(
                        //         StaticData.model!.userProfileImg!)
                        //     : null,
                        // child: (StaticData.model?.userProfileImg == null ||
                        //         StaticData.model!.userProfileImg!.isEmpty)
                        //     ? const Icon(Icons.person,
                        //         size: 30, color: Colors.white)
                        //     : null,
                      );
                    },
                  )),

              title: Text(
                StaticData.model?.name ?? "Guest User", // ✅ Null safe
                style: Theme.of(context).textTheme.titleMedium,
              ),

              subtitle: Text(
                "+92311223344", // ✅ Isko Firestore se bhi laa sakte ho later
                style: Theme.of(context).textTheme.bodySmall,
              ),

              /// 🔹 QR & Language Change Icons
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
                  const SizedBox(width: 15),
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
                /// ✅ Jab user profile pe click kare to profile screen open ho
                Get.toNamed(AppRoutes.profile);
              },
            ),
            const Divider(),

            /// 🔹 Settings Options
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
              icon: Icons.chat,
              title: "chats_title".tr,
              subtitle: "chats_subtitle".tr,
              ontap: () {},
            ),
            settingOption(
              context: context,
              icon: Icons.campaign_outlined,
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
              icon: Icons.storage,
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

            /// 🔹 Logout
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
        ),
      ),
    );
  }

  /// 🔹 Reusable Setting Option Tile
  Widget settingOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback ontap,
    Color? iconColor,
    required BuildContext context,
  }) {
    return Tooltip(
      message: title, // ✅ Accessibility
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
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13),
          overflow: TextOverflow.ellipsis,
        ),
        onTap: ontap,
      ),
    );
  }
}
