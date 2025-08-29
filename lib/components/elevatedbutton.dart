import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final VoidCallback onpressed;
  final String text;
  final Color textolor;
  // final bool isLoding;
  const MyButton(
      {super.key,
      required this.onpressed,
      required this.text,
      this.textolor = Colors.white});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: onpressed,
      child: Container(
        height: height * 0.065,
        width: width,
        decoration: BoxDecoration(
            color: Colors.deepPurple, borderRadius: BorderRadius.circular(30)),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 18, color: textolor),
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class MyButton extends StatelessWidget {
//   final VoidCallback onpressed;
//   final String text;
//   final RxBool isLoading; // 👈 ye add kar diya

//   const MyButton({
//     super.key,
//     required this.onpressed,
//     required this.text,
//     required this.isLoading,
//   });

//   @override
//   Widget build(BuildContext context) {
//     double height = MediaQuery.of(context).size.height;
//     double width = MediaQuery.of(context).size.width;
//     return Obx(() => ElevatedButton(
//           style: ElevatedButton.styleFrom(backgroundColor: Colors.teal,
//             minimumSize: Size(width, height * 0.065),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//           onPressed: isLoading.value ? null : onpressed,
//           child: isLoading.value
//               ? const CircularProgressIndicator(
//                   strokeWidth: 2,
//                   color: Colors.white,
//                 )
//               : Text(
//                   text,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18,
//                   ),
//                 ),
//         ));
//   }
// }
