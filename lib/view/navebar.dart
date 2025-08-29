import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:whatsapp/controllers/theme_controller.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/view/allfriends_screen.dart';
import 'package:whatsapp/view/alluser_screen.dart';
import 'package:whatsapp/view/settings.dart';

class NavebarScreen extends StatefulWidget {
  const NavebarScreen({super.key});

  @override
  State<NavebarScreen> createState() => _NavebarScreenState();
}

class _NavebarScreenState extends State<NavebarScreen> {
  final PageController _pageController = PageController();
  int index = 0;
  final ThemeController themeController = Get.put(ThemeController());
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            SizedBox(
              height: height * 0.1,
              width: width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "app_title".tr,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const Spacer(),
                    // default light mode

                    InkWell(
                      onTap: () {
                        themeController.toggleTheme();
                      },
                      child: const Icon(
                        Icons.brightness_6_outlined,
                      ),
                    ),

                    SizedBox(
                      width: width * 0.1,
                    ),
                    InkWell(
                      onTap: () {
                        index == 0 ? Get.toNamed(AppRoutes.request) : null;
                      },
                      child: Icon(
                        index == 0
                            ? Icons.notifications_outlined
                            : Icons.more_vert_outlined,
                      ),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (value) {
                  print(value);
                  setState(() {
                    index = value;
                  });
                },
                children: const [
                  //first page

                  AllFriendsScreen(),

                  //second page

                  AllUserSCreen(),
                  //third page

                  SettingScreen()
                ],
              ),
            )
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (value) {
            setState(() {
              index = value;
            });
            _pageController.jumpToPage(index);
          },
          items: [
            BottomNavigationBarItem(
                icon: const Icon(Icons.home), label: "nav_all_friends".tr),
            BottomNavigationBarItem(
                icon: const Icon(Icons.person), label: "nav_all_users".tr),
            BottomNavigationBarItem(
                icon: const Icon(Icons.settings), label: "nav_settings".tr),
          ],
        ),
      ),
    );
  }
}
