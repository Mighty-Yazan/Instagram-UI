import 'package:flutter/material.dart';
import 'package:instagram/screens/activitypage.dart';
import 'package:instagram/screens/addpage.dart';
import 'package:instagram/screens/homepage.dart';
import 'package:instagram/screens/profilepage.dart';
import 'package:instagram/screens/searchpage.dart';

class HomeNavScreen extends StatefulWidget {
  const HomeNavScreen({super.key});

  @override
  State<HomeNavScreen> createState() => _HomeNavScreenState();
}

class _HomeNavScreenState extends State<HomeNavScreen> {
  int _selectIndex = 0;

  // Update your pages to include all 5 screens
  final List<Widget> _pages = [
    HomeScreen(),
    SearchScreen(),
    AddScreen(),
    ActivityScreen(),
    ProfileScreen()
  ];

  // Bottom navigation items
  final List<BottomNavItem> _bottomNavItems = [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: '',
    ),
    BottomNavItem(
      icon: Icons.search,
      activeIcon: Icons.search,
      label: '',
    ),
    BottomNavItem(
      icon: Icons.add_box_outlined,
      activeIcon: Icons.add_box,
      label: '',
    ),
    BottomNavItem(
      icon: Icons.favorite_border,
      activeIcon: Icons.favorite,
      label: '',
    ),
    BottomNavItem(
      icon: Icons.account_circle_outlined,
      activeIcon: Icons.account_circle,
      label: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectIndex],
      bottomNavigationBar: Container(
        height: 60,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Color(0xffa5a5a9),
              width: 0.5,
            ),
          ),
          color: Color(0xfff8f8f8), // Your existing background color
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(_bottomNavItems.length, (index) {
            final item = _bottomNavItems[index];
            final isActive = index == _selectIndex;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectIndex = index;
                });
              },
              child: Container(
                padding: EdgeInsets.all(8),
                child: Icon(
                  isActive ? item.activeIcon : item.icon,
                  size: 30,
                  color: isActive ? Colors.black : Colors.black54,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class BottomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  BottomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
  });
}