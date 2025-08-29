import 'package:get/get.dart';
import 'package:whatsapp/view/chat_screen.dart';
import 'package:whatsapp/view/loginscreen.dart';
import 'package:whatsapp/view/navebar.dart';
import 'package:whatsapp/view/profile_screen.dart';
import 'package:whatsapp/view/request_screen.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/view/signup.dart';
import 'package:whatsapp/view/splash_screen.dart';
import 'package:whatsapp/view/update_name.dart';
import 'package:whatsapp/view/update_pass.dart';
import 'package:whatsapp/view/video_preview_screen.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.signUp, page: () => const SignUpScreen()),
    GetPage(name: AppRoutes.navBar, page: () => const NavebarScreen()),
    GetPage(name: AppRoutes.request, page: () => const RequestScreen()),
    GetPage(name: AppRoutes.updateName, page: () => const UpdateNameScreen()),
    GetPage(name: AppRoutes.profile, page: () => const ProfileScreen()),
    GetPage(
        name: AppRoutes.videoPlay,
        page: () {
          final args = Get.arguments as Map<String, dynamic>;
          return VideoPreviewScreen(videoUrl: args["videoUrl"]);
        }),
    GetPage(
        name: AppRoutes.updatePass, page: () => const UpdatePasswordScreen()),
    GetPage(
        name: AppRoutes.chat,
        page: () {
          final args = Get.arguments as Map<String, dynamic>;
          return ChatScreen(
              username: args["username"], chatroomId: args["chatroomId"]);
        }),
  ];
}
