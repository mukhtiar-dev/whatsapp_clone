import 'package:flutter/material.dart';
import 'package:get/get.dart';

void mysnackbar(String message,
    {int seconds = 1, Color bgColor = Colors.blue}) {
  Get.snackbar("", "",
      titleText: const SizedBox.shrink(),
      messageText: Center(
          child: Text(
        message,
        textAlign: TextAlign.center,
      )),
      backgroundColor: bgColor,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: seconds),
      borderRadius: 10,
      margin: const EdgeInsets.all(10));
}
