import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class VideoController extends GetxController {
  final picker = ImagePicker();

  Future<String?> pickAndSendVideo(ImageSource source) async {
    XFile? pickedVideo = await picker.pickVideo(source: source);
    if (pickedVideo != null) {
      final File videoFile = File(pickedVideo.path);
      final String fileName =
          "MukhtiarVideos/${DateTime.now().microsecondsSinceEpoch}.mp4";
      final storageRef = FirebaseStorage.instance.ref().child(fileName);
      await storageRef.putFile(videoFile);
      final String downloadVideoUrl = await storageRef.getDownloadURL();
      return downloadVideoUrl;
    }
    return null;
  }
}
