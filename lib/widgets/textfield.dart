import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class Mytextformfield extends StatelessWidget {
  final String hinttxt;
  final TextInputType? textInputType;
  final bool showCounter;
  final int? maxlenghth;
  final TextEditingController textEditingController;

  const Mytextformfield({
    super.key,
    required this.hinttxt,
    required this.textEditingController,
    this.textInputType,
    this.showCounter = false,
    this.maxlenghth,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height * 0.07,
      child: CupertinoTextField(
        padding: const EdgeInsets.only(left: 20),
        // textAlign: TextAlign.center,
        // maxLines: 2,
        controller: textEditingController,
        maxLength: showCounter ? maxlenghth : null,

        placeholder: hinttxt,
        // : labletxt,

        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: CupertinoColors.systemGrey6),
      ),
    );
  }
}
