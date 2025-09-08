import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/controllers/profile_imge_controller.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileImgController _profileImgController =
      Get.put(ProfileImgController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 50,
          title: Text("profile_title".tr),
          elevation: 0.5,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // ✅ Profile Image
            Obx(() {
              final imgUrl = _profileImgController.profileUrl.value ??
                  StaticData.model?.userProfileImg;

              return InkWell(
                onTap: () async {
                  await _profileImgController.updateProfileImage(
                    ImageSource.gallery, // gallery se pick karega
                    StaticData.model!.uid!,
                  );
                },
                child: Hero(
                  tag: "mazari",
                  child: CircleAvatar(
                      radius: 70,
                      backgroundImage:
                          imgUrl != null ? NetworkImage(imgUrl) : null,
                      child: _profileImgController.isUploading.value
                          ? const CircularProgressIndicator(
                              strokeWidth: 2,
                            )
                          : imgUrl == null || imgUrl.isEmpty
                              ? const Icon(Icons.person, size: 40)
                              : null),
                ),
              );
            }),

            const SizedBox(height: 15),
            TextButton(
              onPressed: () async {
                await _profileImgController.updateProfileImage(
                  ImageSource.camera, // camera se pick karega
                  StaticData.model!.uid!,
                );
              },
              child: const Text(
                "Edit with Camera",
                style: TextStyle(color: Colors.green),
              ),
            ),

            // ✅ User Info ListTiles
            buildProfileInfo(
              context: context,
              icon: Icons.person_outline_outlined,
              title: "name".tr,
              subtitle: StaticData.model!.name ?? "",
              ontap: () => Get.toNamed(AppRoutes.updateName),
            ),
            buildProfileInfo(
              context: context,
              icon: Icons.password,
              title: "pass_title".tr,
              subtitle: "pass_subtitle".tr,
              ontap: () => Get.toNamed(AppRoutes.updatePass),
            ),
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

  Widget buildProfileInfo({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback ontap,
    required BuildContext context,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.transparent,
        child: Icon(icon, color: Theme.of(context).iconTheme.color),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: ontap,
    );
  }
}
