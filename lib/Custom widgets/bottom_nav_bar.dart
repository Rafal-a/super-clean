import 'package:flutter/material.dart';
import 'package:super_clean/nav_tab.dart';

class MainBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const MainBottomNavBar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
    type: BottomNavigationBarType.fixed,
    elevation: 5,
    selectedItemColor: Color.fromRGBO(31, 170, 205, 1.0),
    iconSize: 28,
    currentIndex: currentIndex,
    onTap: onTap,
    items: NavTabs.values.map((element) {
      return BottomNavigationBarItem(
      icon: Icon(element.icon),
    label: element.label
      );
    }).toList()
    );
  }
}
