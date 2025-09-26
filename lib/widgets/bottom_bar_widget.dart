import 'package:coffee_shop/pages/home_screen.dart';
import 'package:flutter/material.dart';

import '../pages/bag_screen.dart';
import '../pages/heart_screen.dart';
import '../pages/notification_screen.dart';

class BottomBarWidget extends StatefulWidget {
  const BottomBarWidget({super.key});

  @override
  State<BottomBarWidget> createState() => _BottomBarWidgetState();
}

class _BottomBarWidgetState extends State<BottomBarWidget> {
  int selectedScreen = 0;
  final List<Widget> screenList = [
    HomeScreen(),
    HeartScreen(),
    BagScreen(),
    NotificationScreen(),
  ];
  void onTappedIndex(value){
    setState(() {
      selectedScreen = value;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screenList[selectedScreen],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedScreen,
        onTap: onTappedIndex,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Image.asset("assets/images/bottom_bar_icon/Home.png", height: 35, width: 23,), label: ""),
          BottomNavigationBarItem(icon: Image.asset("assets/images/bottom_bar_icon/Heart.png", height: 20, width: 20,), label: ""),
          BottomNavigationBarItem(icon: Image.asset("assets/images/bottom_bar_icon/Bag.png", height: 20, width: 20,), label: ""),
          BottomNavigationBarItem(icon: Image.asset("assets/images/bottom_bar_icon/Notification.png", height: 20, width: 20,), label: ""),
        ],
      ),
    );
  }
}
