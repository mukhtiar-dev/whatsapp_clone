import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class PdfController extends GetxController {
  Future<String?> pickAndSendPdf() async {
    FilePickerResult? result = await FilePicker.platform
        .pickFiles(type: FileType.custom, allowedExtensions: ["pdf"]);
    if (result!.files.isNotEmpty) {
      File uploadpdfFile = File(result.files.first.path!);
      final String fileName =
          "MukhtiarPdfFiles/${DateTime.now().microsecondsSinceEpoch}.pdf";
      final storageRef = FirebaseStorage.instance.ref().child(fileName);
      await storageRef.putFile(uploadpdfFile);
      final String pdfdownloadUrl = await storageRef.getDownloadURL();
      return pdfdownloadUrl;

      // sendMessages(pdfdownloadUrl, "pdf");
    }
    return null;
  }
}
