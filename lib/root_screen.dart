import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';

import 'mainScreens/home_screen.dart';
import 'mainScreens/order_screen.dart';
import 'mainScreens/profile_screen.dart';
import 'mainScreens/search_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({Key? key}) : super(key: key);

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {

  late List<Widget> screens;
  int currentScreen = 0;
  late PageController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    screens = const [
    HomeScreen(),
    OrdersScreen(),
    ProfileScreen()
    ];
    controller = PageController(initialPage: currentScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 10,
        height: kBottomNavigationBarHeight,
        onDestinationSelected: (index) {
          setState(() {
            currentScreen = index;
          });
          controller.jumpToPage(currentScreen);
        },
        destinations: const [
          NavigationDestination(icon: Icon(IconlyLight.home), label: "Home", selectedIcon: Icon(IconlyBold.home),),
          NavigationDestination(icon: Icon(IconlyLight.buy), label: "New Orders", selectedIcon: Icon(IconlyBold.buy),),
          NavigationDestination(icon: Icon(IconlyLight.profile), label: "Profile", selectedIcon: Icon(IconlyBold.profile),),
        ],
      ),
    );
  }
}
