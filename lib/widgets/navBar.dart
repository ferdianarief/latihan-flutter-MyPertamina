import 'package:flutter/material.dart';

Widget bottomNavBar(){
  return BottomNavigationBar(
    items: [
      BottomNavigationBarItem(
        icon: ImageIcon(AssetImage("assets/icons/layout.png")),
        label: "Dashboard"
      ),
      BottomNavigationBarItem(
        icon: ImageIcon(AssetImage("assets/icons/home.png")),
        label: "Home"
      ),
      BottomNavigationBarItem(
        icon: ImageIcon(AssetImage("assets/icons/setting.png")),
        label: "Setting"
      )
    ],
  );
}