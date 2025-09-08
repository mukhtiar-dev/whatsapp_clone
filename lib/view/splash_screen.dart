import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/models/user_model.dart';
import 'package:whatsapp/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  getDataSharePref() async {
    final sharePref = await SharedPreferences.getInstance();
    final String? fetchData = sharePref.getString("userId");
    if (fetchData == null) {
      Future.delayed(const Duration(seconds: 5), () {
        Get.offAllNamed(AppRoutes.login);
      });
    } else {
      StaticData.prefId = fetchData;
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("mukhtiarusers")
          .where("uid", isEqualTo: fetchData)
          .get();
      Usermodel model =
          Usermodel.fromMap(snapshot.docs[0].data() as Map<String, dynamic>);
      StaticData.model = model;
      Future.delayed(const Duration(seconds: 3), () {
        Get.offAllNamed(AppRoutes.navBar);
      });
    }
  }

  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    getDataSharePref();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
      child: LottieBuilder.asset("images/loading.json"),
    ));
  }
}
