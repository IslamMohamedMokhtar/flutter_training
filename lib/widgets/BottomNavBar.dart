import 'package:flutter/material.dart';
import 'package:training_flutter/model/NavItem.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;
  final List<NavItem> data;
  final Color selectedItemColor;
  final Color unselectedItemColor;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.data,
    this.selectedItemColor = const Color(0xFFFD5068),
    this.unselectedItemColor = const Color(0xFFB3B3B3),
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent, // Removes ripple effect
        highlightColor: Colors.transparent, // Removes highlight effect
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onItemTapped,
        selectedItemColor: selectedItemColor,
        unselectedItemColor: unselectedItemColor,
        type: BottomNavigationBarType.fixed, // Prevents stretching effect
        items: data.map((navItem) {
            return BottomNavigationBarItem(
              icon: Icon(navItem.icon),
              label: navItem.label,
            );
          }).toList(),
      ),
    );
  }
}
