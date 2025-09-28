import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  
class BottomNavbarWidget extends StatefulWidget {
  const BottomNavbarWidget({super.key});

  @override
  State<BottomNavbarWidget> createState() => _BottomNavbarWidgetState();
}

class _BottomNavbarWidgetState extends State<BottomNavbarWidget> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = const [
    Center(child: Text('Home')),
    Center(child: Text('Cart')),
    Center(child: Text('Favorite')),
    Center(child: Text('User')),
  ];

  final List<Map<String, String>> menuItems = [
    {'icon': 'assets/icons/home_.svg', 'label': 'Home'},
    {'icon': 'assets/icons/cart_.svg', 'label': 'Cart'},
    {'icon': 'assets/icons/favorite.svg', 'label': 'Favorite'},
    {'icon': 'assets/icons/profile_.svg', 'label': 'Profile'},
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bottom Navbar"),
        actions: const [],
      ),
      body: Center(
        child: _widgetOptions[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        unselectedItemColor: Colors.black87,
        elevation: 32.0,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(
          height: 1.5,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          height: 1.5,
          fontSize: 12,
        ),
        items: menuItems.map((item) {
          return BottomNavigationBarItem(
            label: item['label'],
            icon: SvgPicture.asset(
              item['icon']!,
              // ignore: deprecated_member_use
              color: Colors.grey,
            ),
            activeIcon: Container(
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: SvgPicture.asset(
                item['icon']!,
                // ignore: deprecated_member_use
                color: Colors.white,
              ),
            ),
          );
        }).toList(),
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}