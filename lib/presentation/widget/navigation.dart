import 'package:flutter/material.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // icons are placeholders for actual screen widgets for later ... no shiiii
  List<Widget> bodyScreens = const [
    Icon(Icons.home),
    Icon(Icons.map),
    Icon(Icons.scanner),
    Icon(Icons.calendar_month),
    Icon(Icons.feed),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: bodyScreens[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purple.shade400, //temp
        unselectedItemColor: Colors.grey.shade800, //temp
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_rounded),
            label: 'AI Scanner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_rounded),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.newspaper), label: 'Feed'),
        ],
      ),
    );
  }
}
