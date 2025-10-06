import 'package:flutter/material.dart';
import 'package:youtube_explaination/Screens/first_screen.dart';
import 'package:youtube_explaination/Screens/settings.dart';
import 'package:youtube_explaination/Screens/settings2.dart';
import 'package:youtube_explaination/Screens/shopping_basket.dart';
import 'package:youtube_explaination/Screens/testing.dart';
import 'package:youtube_explaination/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectIndex = 0;
  List<Widget> _pages = [
    FirstScreen(),
    ShoppingBasketScreen(),
    BeautifulSettingsScreen(),
    GorgeousSettingsScreen(),
    TestingScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: _pages[_selectIndex],),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory, // disables ripple
          highlightColor: Colors.transparent,    // disables halo
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Color(0xff000000),
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.grey,
          currentIndex: _selectIndex,
          onTap: (index){
            setState(() {
              _selectIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_basket), label: "Shopping"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
            BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
            BottomNavigationBarItem(icon: Icon(Icons.transfer_within_a_station), label: "Testing"),
          ],
        ),
      ),


    );
  }
}
