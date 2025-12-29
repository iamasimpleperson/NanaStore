import 'package:flutter/material.dart';
import 'package:nana_gaming_store/Screen/homeScreen.dart';
import 'package:nana_gaming_store/Screen/profile.dart';
import 'package:nana_gaming_store/Screen/categories.dart';

class ScreenRoute extends StatefulWidget {
  @override
  _ScreenRouteState createState() => _ScreenRouteState();
}

class _ScreenRouteState extends State<ScreenRoute> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    MyHomePage(),  
    Category(),
    Profile(), 
  ];

  BottomNavigationBar get _btmBar {
    return BottomNavigationBar(
      backgroundColor: Color(0xffFF00BF),
      currentIndex: _currentIndex,
      onTap: (index) {
        setState(() {
          _currentIndex = index; 
        });
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.category_rounded),
          label: 'Categories',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
      selectedItemColor: Colors.blue,
      unselectedItemColor: const Color.fromARGB(255, 255, 255, 255),
      type: BottomNavigationBarType.fixed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 0, 195),
      body: _screens[_currentIndex],
      bottomNavigationBar: _btmBar,
    );
  }
}