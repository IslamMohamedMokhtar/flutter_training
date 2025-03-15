import 'package:flutter/material.dart';
import 'package:training_flutter/model/NavItem.dart';

class BottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemTapped;
  final List<NavItem> data;

  const BottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.data,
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
