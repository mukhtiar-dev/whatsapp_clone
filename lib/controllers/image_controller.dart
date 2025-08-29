import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ImageControoler extends GetxController {
  //pick And send img
  final picker = ImagePicker();
  Future<String?> pickAndUploadImg(
    ImageSource source,
  ) async {
    try {
      XFile? pickedImg = await picker.pickImage(source: source);
      if (pickedImg != null) {
        final imgeFile = File(pickedImg.path);
        final String fileName =
            "MukhtiarImgs/${DateTime.now().microsecondsSinceEpoch}.png";
        final storageRef = FirebaseStorage.instance.ref().child(fileName);
        await storageRef.putFile(imgeFile);

        final String downloadUrl = await storageRef.getDownloadURL();
        return downloadUrl;
      }
    } catch (e) {
      print("Error uploading image: $e");
    }
    return null;
  }
}
