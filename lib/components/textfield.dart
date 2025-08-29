import 'package:flutter/material.dart';

class Mytextformfield extends StatelessWidget {
  final String hinttxt;
  final String? labletxt;
  final TextInputType? textInputType;
  final bool showCounter;
  final int? maxlenghth;
  final TextEditingController textEditingController;

  const Mytextformfield({
    super.key,
    required this.hinttxt,
    this.labletxt,
    required this.textEditingController,
    this.textInputType,
    this.showCounter = false,
    this.maxlenghth,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: textEditingController,
      maxLength: showCounter ? maxlenghth : null,
      decoration: InputDecoration(
        hintText: hinttxt,
        labelText: labletxt,
        
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
        ),
      ),
    );
  }
}
