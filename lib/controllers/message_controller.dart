import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class MessageControoler extends GetxController {
  final TextEditingController msgController = TextEditingController();
  RxBool isMessageEmpty = true.obs;
  @override
  void onInit() {
    super.onInit();
    msgController.addListener(() {
      isMessageEmpty.value = msgController.text.trim().isEmpty;
    });
  }

  Future<String?> sendText() async {
    String textmessage = msgController.text.trim();
    if (textmessage.isEmpty) {
      msgController.clear();
      return null;
    } else {
      msgController.clear();
      return textmessage;
    }
  }

  @override
  void onClose() {
    msgController.dispose();
    super.onClose();
  }
}
