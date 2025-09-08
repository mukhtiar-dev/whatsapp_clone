import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/widgets/snackbar.dart';

class ProfileImgController extends GetxController {
  var profileUrl = RxnString();
  RxBool isUploading = false.obs;

  /// Profile image upload & Firestore update
  Future<void> updateProfileImage(ImageSource source, String uid) async {
    try {
      // 1. Image pick karo
      final picked = await ImagePicker().pickImage(source: source);
      if (picked == null) return;
      isUploading.value = true;

      final imageFile = File(picked.path);

      // 2. Upload Firebase Storage
      final ref = FirebaseStorage.instance.ref().child(
          "profileImages/$uid-${DateTime.now().millisecondsSinceEpoch}.jpg");
      await ref.putFile(imageFile);

      // 3. Get download URL
      final downloadUrl = await ref.getDownloadURL();

      // 4. Firestore me update
      await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .doc(uid)
          .update({"userProfileImg": downloadUrl});

      // 5. Local model update
      StaticData.model =
          StaticData.model!.copyWith(userProfileImg: downloadUrl);
      profileUrl.value = downloadUrl;

      isUploading.value = false;

      mysnackbar("Profile updated successfully ✅");
    } catch (e) {
      mysnackbar("Error: $e");
      isUploading.value = false;
    }
  }
}
